Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701745;
	b=MseU6eDW/Px/3vBA6eJbNcd94G3VDlKXFu7cCO/l56ECKw5HPyp7U76SWMITY1HDKbp8
	 uSuLbmdOu9egbj5VJx/Y03w5/VIg1dPWspNMesxPaFr5U9ZIg3XBU/ls+y2jMu5Ood4qR
	 nl5bdKpie78O1QeYR0QblBNq6FifTlhExBG2k5VGOz5tFO8hoTh1lLVL/Ch/DVYqFgxwz
	 3tWRfP32fzqK+UaJZ0vRvhqmTemE3Ml6E3FlHqEkQvMsqGr1UQ8YvqyIXCt98iqVgunYv
	 P97byEd5eE2S4NA3wnXpLCCb9be5E1VoCTWTb4YJk8lnwgOH231sWJtqmoSmETHD2pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701745;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SF/qi+xcETMw0/d4pC7wmrr5Sckl3PZ3FeG+7g/teS8=;
	b=zwLLXwv2M9rRZqcwHBbnE2A7MvJnmIHJZ4Z9cydW82BKU3igLUM4OmqKLWABmfYV2oQ3
	 AlEQ89YpnXPsukD7AVGJeHwXVW/LOyXUlqSwcSNcLpaHAUP0w2BhLz3WiI6uEdqCpCZ38
	 FNxXWO0glTe2jZo2+Ih7S8geJrn8FqBcSNXwg9h4XbZHo83Q6TRg+ny1EC74L0XUndwAj
	 /08S1nlWXGu7r3i9ZVkMzlQjcuV8tRk6fSe87b2o1x33dLzhLrC+bjknfVPR+PqgTqTwm
	 9VyT5i1D8Pcf80A10ALbk2n9jlzd4djlQMJqmRETVvduOkXjLejNJ7Pa0zseGU7jgCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=ZJNBew1Z;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B63606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 07:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=ZJNBew1Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798701742; x=1798960942;
	bh=SF/qi+xcETMw0/d4pC7wmrr5Sckl3PZ3FeG+7g/teS8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZJNBew1ZdEZ4tYcmnq2HpBgNffz5kFdvkB6LeTFfvzlpIiRP5Az+3+MuGxQA5pVsu
	 x71AE2fplY0jS+RL3Uo9rTno4ZU2I0k2MTOIjc5NNkhQNTzPBQAeYi86GkzIjQBth6
	 Nj5qB84XiWc9jpwplVZi5EkA4GUtiw4tWr2FuCzs4YkwMVY/+jg1SGXCrN1VwgjDEY
	 4SJb06kQyqnhVBU+pzhkbuRwJEimu6CvfcrShlKt4L++3MzHoYGxe11pq0jhB6VCRK
	 LnPenE3dys32Uie3vHP14PPzVYZnXULF9iIzMXZnqbDfQ+6u6PQIbim4iDHTilGNLP
	 SVFI4FtyWDBuQ==
Date: Thu, 31 Dec 2026 07:22:18 +0000
To: linux-wireless@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH v3 2/2] wifi: rtw89: clear wildcard packet IDs after scan cleanup
Message-ID: <20261231.rtw89.v3.2.0a3de48918edd22e@jaeyeong.cc>
In-Reply-To: <20261231.rtw89.v3.0.f435c9a963809121@jaeyeong.cc>
References: <20261231.rtw89.v3.0.f435c9a963809121@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 701e025006e24584521a5f7ae6fb2cdff079ad89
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

The hardware-scan packet release helper removes per-SSID entries from
their lists but leaves the deleted wildcard packet IDs in scan_info.
Clear those IDs to RTW89_SCANOFLD_PKT_NONE after deletion so a later
cleanup cannot try to delete an ID that has already been released.

Keep cleanup in the existing callers. Hardware-scan setup failures
already reach rtw89_hw_scan_cleanup().

Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

Changes in v3:
- Remove the redundant error-path releases added in v2; existing callers
  already clean up failed normal scans.
- Keep only wildcard packet-ID invalidation after deletion.
- Send with the PNO fix in one series.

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

