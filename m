Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701738;
	b=i6FTw5L4dQZkcqfxbLu/uwjnfPS5/nAKOSRAZ13S0CS1wEizx0sBqEvGZ8TYC/CHqznv
	 dJcYe0TgXPqZxc2n2xgFxZ/3AFbLnYt0mgXz2fWxb59EQT+f8diH/mCr9tGpbeLO0w5+Y
	 5/2QZX/5kY8zsJRAcbCxhM0a4jvziaQng/7SjsRkFbjqci6UpW0v3m9D44jcuc59JkxbH
	 Wjo8h5egRDoq7QEj5YT3gibr/YeNkbRrWN9ZhhB48pIisDpGdNgGOK5X1FZ5+qf9tw/BL
	 34D1d1LtTgVm6seBh/Nag7kElbNc8wGGDsADf9JgP9GTT4fulPqjqCIR5aTNAiQZlmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701738;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LkQEzAZp5pBQ7nyZ/FP7hROVJ10520RVKM96r5bLA7I=;
	b=SaGItZAk0a8RYYkp9mXLwPovEUfL9anAEN0Dto/zKlNZLRo2fzn9XnCSsMvjfP6DFaOv
	 wd7JNgVnwjh/cHE7gKy7FYRjRmUHnwt2LqCVHQ0P0fgZgkXCKfJZyRy0+5XlZKV26HHDz
	 gTEK1MdrlavYypVpoGbT3ENiWmuJoDj7FEOh3IPDw9+Zs9oEW+hlBGtSbnPUdMVclS0b4
	 BKEfxjdJfW6GRt8+OBxVpW9xntacEtQRqdfmYMoU/pCNy1w6dhSen9eZaoXYEcVcOZk5g
	 EGhGPMh8NYmHAdpFERv8Cf7AM/JGtlzWfMgAbjcgRmo04dv4zGXuR4wjbRsdBKzRZqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=NpMUNFhT;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4703A606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 07:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4703A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=NpMUNFhT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798701736; x=1798960936;
	bh=LkQEzAZp5pBQ7nyZ/FP7hROVJ10520RVKM96r5bLA7I=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=NpMUNFhTY1hGzACN5eV0L2H27UOkU09vElHve1GO+VrjlkhagO2MTGQwoNnqYLPaL
	 PoxCOsRu61F8yJgAp+Ded+SPnAOtU6z2pqgRm+ZJZqoKpwW1dEk0NdfrbrhGvlrh0U
	 xxj4iD3SwtNzj6HuFmQCjaFHEpqhfJICmu8UpGI7Na+qt1qOYMNDOVgOkpP0Oyi7fi
	 PFXB2bA2WQlvQyD1hWH11eqAiB+cGSQkt8TnB/R+cbwIZBtviXEPFNxfaAIp3gdOm+
	 9oymoqLcyFXMdkZ8Cp1etKoo4oWwxPzXgSyH+2dcYVf0XsyaoMuEg/vpUWsfEbOg1n
	 mfRIIlK2rciHA==
Date: Thu, 31 Dec 2026 07:22:12 +0000
To: linux-wireless@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH v3 1/2] wifi: rtw89: release PNO packet offloads on setup failure
Message-ID: <20261231.rtw89.v3.1.c64683ff1fdb01b2@jaeyeong.cc>
In-Reply-To: <20261231.rtw89.v3.0.f435c9a963809121@jaeyeong.cc>
References: <20261231.rtw89.v3.0.f435c9a963809121@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 23b77936721fa3eee98ed99bd2f40f276dd10c3b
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
a later allocation or channel-list command fails. The wildcard-helper,
probe-request allocation and channel-list failure paths return without
releasing the IDs already allocated. Per-match list entries can remain
allocated too, and subsequent setup can lose track of these resources.

Release the packet list from a common error path in
rtw89_pno_scan_offload(), covering both probe-request preparation and
channel-list setup failures. Remove the releases from the lower-level
probe-request helper so its caller owns cleanup, as in normal hardware
scan. Keep the local skb and unlinked info cleanup in the helper.

Mark each wildcard ID unused after deletion so later cleanup cannot
attempt to delete the same ID again.

This issue was found with static analysis.

Fixes: c0bc1bce12e4 ("wifi: rtw89: wow: add WoWLAN net-detect support")
Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

Changes in v3:
- Move packet-list cleanup to one error path in rtw89_pno_scan_offload().
- Remove packet-list releases from rtw89_pno_scan_update_probe_req().
- Send with the normal-scan cleanup patch in one series.

 drivers/net/wireless/realtek/rtw89/wow.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/wow.c b/drivers/net/wireles=
s/realtek/rtw89/wow.c
index 91fbb6d..379f03f 100644
--- a/drivers/net/wireless/realtek/rtw89/wow.c
+++ b/drivers/net/wireless/realtek/rtw89/wow.c
@@ -1472,8 +1472,10 @@ static void rtw89_fw_release_pno_pkt_list(struct rtw=
89_dev *rtwdev,
=20
 =09for_each_set_bit(idx, rtwdev->supported_bands, NUM_NL80211_BANDS) {
 =09=09wildcard_pkt_id =3D scan_info->wildcard_pkt_id[idx];
-=09=09if (wildcard_pkt_id !=3D RTW89_SCANOFLD_PKT_NONE)
+=09=09if (wildcard_pkt_id !=3D RTW89_SCANOFLD_PKT_NONE) {
 =09=09=09rtw89_fw_h2c_del_pkt_offload(rtwdev, wildcard_pkt_id);
+=09=09=09scan_info->wildcard_pkt_id[idx] =3D RTW89_SCANOFLD_PKT_NONE;
+=09=09}
 =09}
=20
 =09list_for_each_entry_safe(info, tmp, pkt_list, list) {
@@ -1514,7 +1516,6 @@ static int rtw89_pno_scan_update_probe_req(struct rtw=
89_dev *rtwdev,
 =09=09info =3D kzalloc_obj(*info);
 =09=09if (!info) {
 =09=09=09kfree_skb(skb);
-=09=09=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
 =09=09=09return -ENOMEM;
 =09=09}
=20
@@ -1522,7 +1523,6 @@ static int rtw89_pno_scan_update_probe_req(struct rtw=
89_dev *rtwdev,
 =09=09if (ret) {
 =09=09=09kfree_skb(skb);
 =09=09=09kfree(info);
-=09=09=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
 =09=09=09return ret;
 =09=09}
=20
@@ -1550,13 +1550,13 @@ static int rtw89_pno_scan_offload(struct rtw89_dev =
*rtwdev, bool enable)
 =09=09ret =3D rtw89_pno_scan_update_probe_req(rtwdev, rtwvif_link);
 =09=09if (ret) {
 =09=09=09rtw89_err(rtwdev, "Update probe request failed\n");
-=09=09=09return ret;
+=09=09=09goto err_release_pkt;
 =09=09}
=20
 =09=09ret =3D mac->add_chan_list_pno(rtwdev, rtwvif_link);
 =09=09if (ret) {
 =09=09=09rtw89_err(rtwdev, "Update channel list failed\n");
-=09=09=09return ret;
+=09=09=09goto err_release_pkt;
 =09=09}
 =09}
=20
@@ -1578,6 +1578,10 @@ static int rtw89_pno_scan_offload(struct rtw89_dev *=
rtwdev, bool enable)
 =09rtw89_mac_scan_offload(rtwdev, &opt, rtwvif_link, true);
=20
 =09return 0;
+
+err_release_pkt:
+=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
+=09return ret;
 }
=20
 static int rtw89_wow_fw_start(struct rtw89_dev *rtwdev)

