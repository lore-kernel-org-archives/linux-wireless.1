Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695468;
	b=SjpdF3EuFHCzYiqEH8imOBqK4yKJTMzNkJlpj2AwCItrdbmd8N6QH1t23gT2/qATOiCn
	 9e0UVyQMF96mZosCzCMnFDKNFMzSdfCVoo7EW6CAe4ogYaWbdJdikKE1FQmGJPw3NXksa
	 ImCZBJbDYwoK6xZ7WwNrXoBjri3PImhj15uY5nDiOq/1cG+HTTcccr/1UQKj1cWRQce/I
	 vJ3azhzW8zDhIDXq6NaqDSxg4bTdLEtg5+DPdB8Hpaz2FAMpnfu6jzii7mjIhujOvsKbr
	 MGRJoFict6P9Mm0omdAB1dE1p6DkfPzdA004r4d3SQFhDBAAfvqfAaf16loZFlQze+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695468;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HaPxs5j2HWWLeonkcHwLiwV6A7yLFS5VytF6jxxV12o=;
	b=GnjrNLRNdAQhujatjrmXb1QuYLlRs/YKP1TS1F2lkQqFzsroJEJ1iGAb68jEu/eYulEs
	 J3Fvmk5pMTMwGfynL8LH1CVpNUI4D52x3pjL8Eh7LCI2rMRz1+Bn2sZPlwxJdBORK9yyI
	 BXXK9jg93Dh4exoYxzUTvGxK0uhRy/f2uQaTUVpm3d1PXzqI0TDVwJGSSCglQ40JygtIY
	 jieNRLkSpa7kY71jKyjEzZML1D9zNFeJ4HMGyyX+NluhCQzeukrTBlj1RBOieGkNZuWk2
	 0XQCFdoVY9XBeZR7LaMJ/1glA2oZ8KTw26f6ywOoDqbjymJS0UeOR5jWO2ZMSSqnOtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=qfpN5qbq;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28047606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 05:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28047606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=qfpN5qbq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798695466; x=1798954666;
	bh=HaPxs5j2HWWLeonkcHwLiwV6A7yLFS5VytF6jxxV12o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qfpN5qbqMmikr4vL+SMdU7Kf4X2Nua1xxvVPpJsgaKFFKrxq1Q9G07VtZpoZSQ1Zq
	 l+AHE6kokmVClTs99vzifiZBdz5wyvuUX6ESBx31IQXVwgPqx8NdH6out0ADuyF2eV
	 KKTn72XSa10vmVsIvbD+ErqiVC2QTIVJZo+0ZIw7aDUKzUSV11Hiu6Iw/cxR7wt/XT
	 JJ1H7rSwt62Toi7bX7BIGL6IwHeamOoNLwOAzmH8ayY2hBvEHe5hT++36lBYI1t3FZ
	 PrRz2c5BlhCuXxIXk8fax5xYEAlZxA//l4/K0l+YtngBSjbqqMfPGrXUYRcX/p3yw/
	 T+IZQhXRAzjPA==
Date: Thu, 31 Dec 2026 05:37:44 +0000
To: linux-wireless@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH] wifi: rtw89: clear wildcard packet IDs after scan cleanup
Message-ID: <20261231.rtw89-scan.c02688001b0862cc@jaeyeong.cc>
In-Reply-To: <dcbf7b311a7b49c6bdcd61c62c06a3af@realtek.com>
References: <20261227.bug22.266b48aad3bde087@jaeyeong.cc> <dcbf7b311a7b49c6bdcd61c62c06a3af@realtek.com>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 618ba6665b121ce5657257d7e5449b7ab2ec0d9f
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

rtw89_hw_scan_release_pkt_list() deletes wildcard probe-request packet
offloads but leaves their IDs in scan_info->wildcard_pkt_id. The
per-SSID list entries, in contrast, are removed during cleanup.

Set each wildcard slot to RTW89_SCANOFLD_PKT_NONE after releasing its
packet offload so subsequent cleanup does not attempt to delete the
same ID again. This matches the PNO packet-offload cleanup.

Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

This is the separate scan cleanup change requested by Ping-Ke Shih
in the review of the PNO setup failure fix.

 drivers/net/wireless/realtek/rtw89/fw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless=
/realtek/rtw89/fw.c
index a591525..2a4d131 100644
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

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a

