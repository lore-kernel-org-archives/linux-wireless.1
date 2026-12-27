Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356822;
	b=HYAZO72yUnnBcQiWzNL0POikgRecvoNOSWFHNvLISra/g2+m+LRAoshIiDA9mB8i2cM0
	 Hm/AyopjlulO7c7gQgrwHhXFiRbRVFHnvsXc2zL3mj9H/bYeknqSaiqeMeZVc8QQrnhIO
	 dTKQNGnc6EiXQhx40Q978NFpBfuLsB0ooCmX+qAtoNGUmgfSX2YMc+VCyWizb2Gbwhwk2
	 ol2+wJT/VAmL5yW28j3mtFJWmFpFsJdgxY/AFkgVI0SDhUog5CzqaumlGZcexbojM8F1Y
	 WQPK+PvTuNi5WiCzGPOqbjL+luzUnrUzOnBCACg0ahoT8AAaY5gLvnHURdN8e+A0U+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356822;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1mNOQq81pBIiIm3IWQ4wRrCizBACKw7oyvtC1rgtbSo=;
	b=1MpmgniZa/S87kyT5hQDVU894W/pcNasMRYfGL9PDpWXzEFIlJ+6qXToX2wi0xCWkaJe
	 iDWxY1BCl6xVVZyv2zYdV5T1YQBhlDAnEElM112GtSqTi9ooZA7+3tQbVUOvibN9+5tlU
	 iaohcBaRLykYWvwjs0hMUB4ZNcIFKkBczekSibn9SME+aKpL5lwtQa0ZwkwxyLJVN/ZUG
	 UeEfv11Tm/bMW3U+jbnqgLVLqqHRVRXrAfnIRrhhRgAeu2yKUDIOJef5bbAUpDoQ/ws3x
	 EfktmgnkZfp5vxQCDOLJMntQOnwGZNG0uFVDwLXFL8jLxkIX+f8NOTDCJEMuwpe83YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=n+rG9JxU;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E27606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 07:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=n+rG9JxU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356820; x=1798616020;
	bh=1mNOQq81pBIiIm3IWQ4wRrCizBACKw7oyvtC1rgtbSo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=n+rG9JxU5SQcsTG0ICKvjNL6GIPCh3eGVU9LQBWeQvYcXqRJk0ShbQIECKDFKPxZC
	 PXwTXxAjXTj6zWQmmFU/mIMgn4YA6MsdIs5m3Nb9Eee1fn7kI0rJK0tmMj4WqnIVIA
	 eSxCLEso3tnznz3UmTBR4Wn9Lja4VTOrJ+fFzfjA3Kk/ywicy6vppF/iEgtcVPTba3
	 /mGVPYgW3ijdM9xriUDH3ieqelBCXgIk6wBjNX9HArMkaag06yssn8thfxEk9UaFc6
	 BWinAVs89SnKo1E++AGf6xjhg+digu65O3qTzRYjh4I05pSPW/268mTbSDRZpKHaix
	 7Hsp0MEIENw2g==
Date: Sun, 27 Dec 2026 07:33:34 +0000
To: linux-wireless@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH] wifi: rtw89: release PNO packet offloads on setup failure
Message-ID: <20261227.bug22.266b48aad3bde087@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: b684e8cb15f60aec1125ef02352a07c471e619fb
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

PNO setup can allocate wildcard and per-match packet-offload IDs before
a later allocation or channel-list command fails. The wildcard helper
can also fail after allocating IDs for earlier bands.

The wildcard-helper failure, probe-request allocation failure and
channel-list command failure paths return without releasing the IDs
already allocated. Per-match list entries can remain allocated too.
Subsequent setup can lose track of these resources.

Run the existing release helper on these failure paths, as is already
done for packet-offload information allocation and command failures.
Mark each wildcard ID unused after deleting it so later cleanup cannot
attempt to delete that ID again.

This issue was found with static analysis.

Fixes: c0bc1bce12e4 ("wifi: rtw89: wow: add WoWLAN net-detect support")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

 drivers/net/wireless/realtek/rtw89/wow.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/wow.c b/drivers/net/wireles=
s/realtek/rtw89/wow.c
index 928faf7..460d182 100644
--- a/drivers/net/wireless/realtek/rtw89/wow.c
+++ b/drivers/net/wireless/realtek/rtw89/wow.c
@@ -1475,8 +1475,10 @@ static void rtw89_fw_release_pno_pkt_list(struct rtw=
89_dev *rtwdev,
 =09=09=09continue;
=20
 =09=09wildcard_pkt_id =3D scan_info->wildcard_pkt_id[idx];
-=09=09if (wildcard_pkt_id !=3D RTW89_SCANOFLD_PKT_NONE)
+=09=09if (wildcard_pkt_id !=3D RTW89_SCANOFLD_PKT_NONE) {
 =09=09=09rtw89_fw_h2c_del_pkt_offload(rtwdev, wildcard_pkt_id);
+=09=09=09scan_info->wildcard_pkt_id[idx] =3D RTW89_SCANOFLD_PKT_NONE;
+=09=09}
 =09}
=20
 =09list_for_each_entry_safe(info, tmp, pkt_list, list) {
@@ -1500,16 +1502,20 @@ static int rtw89_pno_scan_update_probe_req(struct r=
tw89_dev *rtwdev,
=20
 =09ret =3D rtw89_hw_scan_append_wildcard_probe_req(rtwdev, rtwvif_link,
 =09=09=09=09=09=09      rtwvif_link->mac_addr, true);
-=09if (ret)
+=09if (ret) {
+=09=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
 =09=09return ret;
+=09}
=20
 =09for (i =3D 0; i < num; i++) {
 =09=09skb =3D ieee80211_probereq_get(rtwdev->hw, rtwvif_link->mac_addr,
 =09=09=09=09=09     nd_config->match_sets[i].ssid.ssid,
 =09=09=09=09=09     nd_config->match_sets[i].ssid.ssid_len,
 =09=09=09=09=09     nd_config->ie_len + sizeof(basic_rate_ie));
-=09=09if (!skb)
+=09=09if (!skb) {
+=09=09=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
 =09=09=09return -ENOMEM;
+=09=09}
=20
 =09=09skb_put_data(skb, basic_rate_ie, sizeof(basic_rate_ie));
 =09=09skb_put_data(skb, nd_config->ie, nd_config->ie_len);
@@ -1559,6 +1565,7 @@ static int rtw89_pno_scan_offload(struct rtw89_dev *r=
twdev, bool enable)
 =09=09ret =3D mac->add_chan_list_pno(rtwdev, rtwvif_link);
 =09=09if (ret) {
 =09=09=09rtw89_err(rtwdev, "Update channel list failed\n");
+=09=09=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
 =09=09=09return ret;
 =09=09}
 =09}

