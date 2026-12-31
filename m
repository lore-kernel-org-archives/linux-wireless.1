Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703229;
	b=C4nVwEulBPumWUHhZiEjQur4WQEUuwDXWrRnhp7aY8DZ78y5O0xIMe2JeVbvGnFfF9jK
	 hnvmvGIjfv8yugzT/G85FoVNqogB+7WAosPhA9PDB6l9QY1u/wyBMQ9l2B0KXFE8QSqf+
	 pk20z4dQWaCmX5azorgj0X6l1cj7NsfJQi/fBxE/XPEWXoFeA1briUatSAUEn3yfJSDm3
	 peZDpLZ8/eURREb/ajcAO80kGpdFlLyIeretO002xdE7hAE825c88KbxEtPGXcIANcvy7
	 7hSc0YbVAsQD86WaWcW8yFJcIDm1ce4iIHr0Q2QMBPLCZXwuMbDfZpgAdVThQgS6fHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703229;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RXM9YzUWk2F22/+bZ4QM8Mc7JGRlpnktTSQwwhXYijQ=;
	b=PsqAfxO3M6AzqEpwTffOKTgG7PPPzI5VVo3JpAD4rdZUI6/WEK0qqoRkyuAGidP9YF6k
	 Qr/br3Sv9mM00jAmVqSTNx7krj4Dw2WVDKQZdWchAujQbRucpSyamAq1uBZuEKNRTNl3i
	 va7yeaVIo0K2yFUS+Rj8s11nGtqhkyWQdMDM4r2EMVC1qZG86a9dK1RGu8WpFHwmaE53F
	 HUEp2hwAdnCC5DRUleZAltDMz/xF0yxbUrhKRvuFPmodpxmqe7AZ2yDocKUEgmKqiJd2T
	 3ZR0cGx6k8pgIQVHOcTMasD0ZLKHN6pyW4qEhmO7wIaYBwvu8bQDNC3W2BKUlmc7rKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b="H/oazQ6F";
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF13606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 07:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF13606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=H/oazQ6F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798703226; x=1798962426;
	bh=RXM9YzUWk2F22/+bZ4QM8Mc7JGRlpnktTSQwwhXYijQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=H/oazQ6FrENZCz1wMeaM7fbHkdyHgzKvQbnozNgzIMiuxN1U2o7chZkGZkRUr/CRK
	 +TTjxYfGgcljr12UtThogEnW5Zlg7+asZqliw5fPKQjyJDDaztDI9rC/NGRpKO4KUv
	 D9d2p29/OqFepVnuUflv+IQK2bt88/R9O4CB2TCd1hEXCjh4j6sJ8tChVTHRlRx9vC
	 +YF1G6B3vxTP8foiF8u5Vtnm6dp1dGxew5dLHzVe7LlAKf+bb9CMnHJzVbccn+J04T
	 eKrmRNkFJTEsKi4KCvw2W+CXX/BXjlLcjVpeHmbmJb3ukRXLrpcGK0cnhN+hw5xt7c
	 GdrOLkYmp6SbQ==
Date: Thu, 31 Dec 2026 07:47:03 +0000
To: linux-wireless@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH v4] wifi: rtw89: release PNO packet offloads on setup failure
Message-ID: <20261231.rtw89-pno.v4.85b1892bb23c8864@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 6a10bfb60d213dfab3b994d3ea84bd5257a06bb9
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

This issue was found with static analysis.

Fixes: c0bc1bce12e4 ("wifi: rtw89: wow: add WoWLAN net-detect support")
Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

Changes in v4:
- Drop the normal-scan patch from the series.
- Remove wildcard packet-ID invalidation from the PNO release helper,
  as requested. Keep the common PNO setup error path from v3.

Previous review:
https://lore.kernel.org/r/7b0c3840dd8b40938155a117d14697d3@realtek.com

Compile-tested wow.o on x86_64 with Clang 22 (W=3D1).

 drivers/net/wireless/realtek/rtw89/wow.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/wow.c b/drivers/net/wireles=
s/realtek/rtw89/wow.c
index 91fbb6d..db987ba 100644
--- a/drivers/net/wireless/realtek/rtw89/wow.c
+++ b/drivers/net/wireless/realtek/rtw89/wow.c
@@ -1514,7 +1514,6 @@ static int rtw89_pno_scan_update_probe_req(struct rtw=
89_dev *rtwdev,
 =09=09info =3D kzalloc_obj(*info);
 =09=09if (!info) {
 =09=09=09kfree_skb(skb);
-=09=09=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
 =09=09=09return -ENOMEM;
 =09=09}
=20
@@ -1522,7 +1521,6 @@ static int rtw89_pno_scan_update_probe_req(struct rtw=
89_dev *rtwdev,
 =09=09if (ret) {
 =09=09=09kfree_skb(skb);
 =09=09=09kfree(info);
-=09=09=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
 =09=09=09return ret;
 =09=09}
=20
@@ -1550,13 +1548,13 @@ static int rtw89_pno_scan_offload(struct rtw89_dev =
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
@@ -1578,6 +1576,10 @@ static int rtw89_pno_scan_offload(struct rtw89_dev *=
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

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a

