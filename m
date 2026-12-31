Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698792;
	b=1Ny9KOIVejOBvVp7lfZTavKTd/7QirTV3oC7yZRI+vc7iOvTkJMW4GcJKKU4DqyYWhaS
	 Ndr29JHNwgTIPC1r13KaSs4mfGS5RvwXFseInJhzszDbwuNCx7SvfuvtDW7tczqjpCUIf
	 0ktubQccSaOih9K7D2PgyCTcbOmq6rQVXOw/Ujp1anQj4eRT5czXTaYNkXVsu0ejCAQnN
	 KZaLDP++KK0nQLZtsAcxnl6nP+YJ4vbl7xgZzCiOYvOY5cxS0yMzXk7DgoydbcRRDVrm5
	 0HU9v19YGCAvMYVlw/jV8Ib2X6DEyDwpvIeqTW6IkNI8v/j085zQaUXuN/unRTBY6vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698792;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IrQlr12V+cdZNPd3sfu6N0cFmLV2TWhmc4qghD0L3M8=;
	b=3wh608oKr8jEHz258MhKJ1GFoGzrUpxGWtZsInmMrTsQQOaDUZMt8hOq5jjFuLx/nzUG
	 Ls8FxLxixnSmgd+IJ4afTdFzFgOcLUFMbaIBqoQGwr8+7TnluiUG4BTa+kL+NbF2rZTFE
	 0272Tx98ppUvLpwc5dttTrZFfKLec6lnWBj4m4iVdaWQbrvwIPsx1W7aiQbG1zYBtZBSl
	 uAvJawf4aFdyt2vl5bsZ5w9yKQ0mWrKRE574fW9IvfjdqGx2JuILnxlFy8Hx8vhC7cxfP
	 voGjUuPjBiChjKj2xazMxRzceHiqxXmTKP7wNoiOddLFisOYPaAhjnRZsLt2oMb4Lvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b="Jq/Vv8vI";
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864A4606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 06:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=Jq/Vv8vI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798698785; x=1798957985;
	bh=IrQlr12V+cdZNPd3sfu6N0cFmLV2TWhmc4qghD0L3M8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Jq/Vv8vIqYOrtDdkV1Sc5j14+36sdXfFgYFSK4v4FOwyz5FR1255B11C/uxiqyPj4
	 1+F1xlOjxpgWaEtujgVFGRTxyyudyyZ/M/drmcz6Hp97a1o/6pCY3XjZVNDO5t4Fzg
	 ZPUyb0eEPiYVAu4iFLLn4VRIx45vYPMggIk6Ge6znmkCatkJE3tEnnaJuvBn5lEya7
	 snDhCescZlWHpNLB5jPSavliaMv+8u4iPKWwlzGsogBESbKJenea+tohGwLpl1X6dz
	 9jehX+3brJprP8wjNXiWzHQsuMKDoI6ATn9ehdDPfoX/h2u/Z09tmKGYqQHjJC99Nr
	 HAnxLjYV70KXQ==
Date: Thu, 31 Dec 2026 06:33:02 +0000
To: linux-wireless@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH v2] wifi: rtw89: release scan packet offloads on setup failure
Message-ID: <20261231.rtw89-scan-v2.e87bc60c1ae1ba93@jaeyeong.cc>
In-Reply-To: <cfca4d6fef304be78546ba07789e2547@realtek.com>
References: <20261227.bug22.266b48aad3bde087@jaeyeong.cc> <dcbf7b311a7b49c6bdcd61c62c06a3af@realtek.com> <20261231.rtw89-scan.c02688001b0862cc@jaeyeong.cc> <cfca4d6fef304be78546ba07789e2547@realtek.com>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: e52125d1b018a4bb4575f7fe4c946490fb6b0c35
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

Release the wildcard and per-SSID packet offloads when normal hardware
scan setup fails while preparing probe requests or submitting the channel
list. This applies the packet cleanup pattern used for PNO setup to the
corresponding hardware-scan failure paths.

Reset each wildcard ID after deletion. Per-SSID entries are already
removed from their lists by the release helper. The subsequent caller
cleanup can therefore release the remaining scan state without deleting
the same packet offloads again.

Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

Changes in v2:
- Extend the scan change to release packet offloads on wildcard setup,
  per-SSID probe-request allocation/offload, and channel-list submission
  failures, following the PNO cleanup pattern requested in review.
- Keep wildcard ID invalidation so the caller's later cleanup is safe.
- Update the title and description to cover the full scan change.

 drivers/net/wireless/realtek/rtw89/fw.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless=
/realtek/rtw89/fw.c
index a591525..7b3dec8 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -9924,8 +9924,10 @@ static void rtw89_hw_scan_release_pkt_list(struct rt=
w89_dev *rtwdev)
=20
 =09for_each_set_bit(idx, rtwdev->supported_bands, NUM_NL80211_BANDS) {
 =09=09wildcard_pkt_id =3D scan_info->wildcard_pkt_id[idx];
-=09=09if (wildcard_pkt_id !=3D RTW89_SCANOFLD_PKT_NONE)
+=09=09if (wildcard_pkt_id !=3D RTW89_SCANOFLD_PKT_NONE) {
 =09=09=09rtw89_fw_h2c_del_pkt_offload(rtwdev, wildcard_pkt_id);
+=09=09=09scan_info->wildcard_pkt_id[idx] =3D RTW89_SCANOFLD_PKT_NONE;
+=09=09}
=20
 =09=09list_for_each_entry_safe(info, tmp, &pkt_list[idx], list) {
 =09=09=09if (test_bit(info->id, rtwdev->pkt_offload))
@@ -10080,22 +10082,28 @@ static int rtw89_hw_scan_update_probe_req(struct =
rtw89_dev *rtwdev,
 =09int ret;
=20
 =09ret =3D rtw89_hw_scan_append_wildcard_probe_req(rtwdev, rtwvif_link, ma=
c_addr, false);
-=09if (ret)
+=09if (ret) {
+=09=09rtw89_hw_scan_release_pkt_list(rtwdev);
 =09=09return ret;
+=09}
=20
 =09for (i =3D 0; i < num; i++) {
 =09=09skb =3D ieee80211_probereq_get(rtwdev->hw, mac_addr,
 =09=09=09=09=09     req->ssids[i].ssid,
 =09=09=09=09=09     req->ssids[i].ssid_len,
 =09=09=09=09=09     req->ie_len);
-=09=09if (!skb)
+=09=09if (!skb) {
+=09=09=09rtw89_hw_scan_release_pkt_list(rtwdev);
 =09=09=09return -ENOMEM;
+=09=09}
=20
 =09=09ret =3D rtw89_append_probe_req_ie(rtwdev, rtwvif_link, skb, i);
 =09=09kfree_skb(skb);
=20
-=09=09if (ret)
+=09=09if (ret) {
+=09=09=09rtw89_hw_scan_release_pkt_list(rtwdev);
 =09=09=09return ret;
+=09=09}
 =09}
=20
 =09return 0;
@@ -11141,8 +11149,10 @@ int rtw89_hw_scan_offload(struct rtw89_dev *rtwdev=
,
 =09opt.delay =3D rtwdev->scan_info.delay;
 =09if (enable) {
 =09=09ret =3D mac->add_chan_list(rtwdev, rtwvif_link);
-=09=09if (ret)
+=09=09if (ret) {
+=09=09=09rtw89_hw_scan_release_pkt_list(rtwdev);
 =09=09=09goto out;
+=09=09}
 =09}
=20
 =09if (rtwdev->chip->chip_gen =3D=3D RTW89_CHIP_BE) {

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a

