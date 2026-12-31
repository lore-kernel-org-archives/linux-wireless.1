Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695451;
	b=uXp4Gx2eeAlNfzFqFNDNVg1jGHOIjqV+uOjFVpLFB9dlR0lykDLQh56OXyvxQdetoIHW
	 +tlHsUwExBQ5602JNVzHTI+r5mHxeeyHYMiYGbVRSMTMoC38EPgXkeZOHLw6hpEMRphc8
	 P4XQoDZgHROeFiGwpD8s7HdnwzO4UkgtAzOvCT0v7v0qUikuMlVWjFTAEbupFs9f80TXi
	 fKz44U4NJaQ+8mwPF4Nwk2+hw1oOCbaBZq1TECfEYuyUudCqp3/cxfVyqhdKhtAHPcdn0
	 n3L12mruflOTksIysl2DetNW3kquPVthROVx3nudI49lj3446fXhT+DBX2fP/XC3CdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695451;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+uxZKFJMbcrN21se87dtRVVTRRso783mYPmC0XhNJe0=;
	b=icuYdNQgDHh5bhlrm3HM+GRGvqGODHTgbWZCKVdTUiyvoY+xUkrnzNh5NzzdgUCqIsPs
	 hz9B/RowCgkNqMHUm5KR1JpP5aagOTMiZmfOV2NMGOgjyG5Ie+9EEIGndmTuFzTZ7qlM6
	 PektIDupOQeccJzwWePgDZiq4n6eLCFCvHhvMawx3dmcuZV/+VPqcDyV55ySjEqkwOcQS
	 UAe3MocS2ophzZeDtym1IH5NtM114f53VU5h9f74gRUBAHzDg/vpF/76C15Wq+xqq7MLO
	 jgbzjeq0hJ9TLBXUJ1av+PPTJ0e56kGsUAJor+YPqZrYc5yMdtfh7TeH7W14+aTxNTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=kjIIU8+M;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA198606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 05:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA198606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=kjIIU8+M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798695447; x=1798954647;
	bh=+uxZKFJMbcrN21se87dtRVVTRRso783mYPmC0XhNJe0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=kjIIU8+Mu/POCv2ntdSbX//c9FVuS64dEaMYHbVigOKWUKvXmA9fUh8b2h/5/+R51
	 OU8prX3t8j/+1+H5LWVy+vIERyfVHC90SAncshH0fhE2zj2yj3Kr4QYHNmYbozWiEd
	 bnNcRSMlEw50pOyNi36H+UhxJ4xToB8cwJX7OoS/f9zIKkmlETlF9fSsmtCFDP5NSZ
	 UsFtyOINXGmsVv2wrnlCaz/0XNu/Sg9rC8pf4ZELPOcQNgjXDPXkG95QYckwR1olhE
	 wUAH9d0iAAKeeMEhLTyD7smCtyBPTmdozro3ZBnz1LgVS6nLOL08yGsL6atSJmtTzh
	 4w19vjcobF7eg==
Date: Thu, 31 Dec 2026 05:37:23 +0000
To: linux-wireless@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Subject: [PATCH v2] wifi: rtw89: release PNO packet offloads on setup failure
Message-ID: <20261231.rtw89-pno-v2.2554c1941c230336@jaeyeong.cc>
In-Reply-To: <dcbf7b311a7b49c6bdcd61c62c06a3af@realtek.com>
References: <20261227.bug22.266b48aad3bde087@jaeyeong.cc> <dcbf7b311a7b49c6bdcd61c62c06a3af@realtek.com>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: b0fa2a8103dec21b6ce8f187fb1893491f996829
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
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

Changes in v2:
- Rebase onto rtw-next (ce5f3ec3f7a0).
- Add Ping-Ke Shih's Acked-by.
- Send the hardware-scan cleanup change as a separate patch.

 drivers/net/wireless/realtek/rtw89/wow.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/wow.c b/drivers/net/wireles=
s/realtek/rtw89/wow.c
index 91fbb6d..6653320 100644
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
@@ -1497,16 +1499,20 @@ static int rtw89_pno_scan_update_probe_req(struct r=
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
@@ -1556,6 +1562,7 @@ static int rtw89_pno_scan_offload(struct rtw89_dev *r=
twdev, bool enable)
 =09=09ret =3D mac->add_chan_list_pno(rtwdev, rtwvif_link);
 =09=09if (ret) {
 =09=09=09rtw89_err(rtwdev, "Update channel list failed\n");
+=09=09=09rtw89_fw_release_pno_pkt_list(rtwdev, rtwvif_link);
 =09=09=09return ret;
 =09=09}
 =09}

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a

