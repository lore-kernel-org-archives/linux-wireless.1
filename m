Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173440;
	b=3crflcf63zLwfvxkWJ57Q+4u7SgTWMzXOoup77QRF0jJ24Spjy0uASz+sBDzVcH1wbDO
	 5WpWhlosPIfQ02kPdCifG1KHS31HvOmi0OHSaaHguDcWLGJ4eiyGsXgGA7J9OWUoJHMVc
	 uuqRtYhuWwa0xFB0rJ0knpViUmItlngRou2Bg0KYTtSpZz0VA3WTKtwDFyZY5ogVeMTMF
	 sobVlwWV8Q6zH4Ngw1jptiVP6U9b3BsACOFdh7bo2eTl70OYUcEDFksl2PqSOjt7CRL5P
	 mwM25l7oUssWBmPCvTUZNykB/NvHAhwrwkXQwhbbHFgAymTo20UjKcAh+o+6mfY4Eog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=;
	b=CJG9M2jtaqFg7OPo7lVUDlg4LD1NJpZXOLeStm+bFNJ+aJiNzgGcCKZcEn+DnNIFnA6k
	 Euj3WlSCTA4uZkbebApwlNK58qwqZ9RqDyUwvSKgvC/U46bUpdkkXQCXiwAjPqRf5DWzF
	 2MDTZmto2Ge3AKzovbdYPk1uB5WMki9CYMown3PIka5wFx3oNfwOC/dxREVpPEV+Xo0iN
	 lBIvN9J64U850euu2UBC5JoAKzIJqgj8ssnHVvUNnWoiyUtQROAO0x92PA1icHGfWisPd
	 NSXV7GB6nlajCwXYa22VCvjpuGJcyCf9pVATRgPiBTcM937ECS47oW29h6sfPO28uaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7puRFhT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOMs1Ger;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7000606A698
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7000606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7puRFhT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOMs1Ger
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41PpU996765
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=v2aql3IjG7q
	Ivo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=; b=K7puRFhTlpandw6QKYCZ47iBH0w
	NxftVvD4J8AYyA9MHIM9llSqWo67SWdJzovblWrHhK+EM3y6bhFqujQhSQS5jyEM
	1a2GgpREuA1ZXJyrqiljxYKE377viB3B0QzV1hPmhRjFZzu4tS7Vj+JoDuODtIX4
	tZlIOtbmq3pCj5Ud3QE69uvETqBdgQKhuCN+aQDPl24MNQgXZM/7Yly8Kb0lqn5X
	PL4KX4RokMBecj+QL6JO4xUyPhn35EgoF45xTdEb6nBbl2dQUZ22LdF6yjYZeYq9
	Tnr9UofciF/OtjOY+PS7JMeuOZDr6ZoiCO6+wtrEOweul/qV1PTBMJSnDag==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw74fk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41b099809so2802237a91.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 20:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173438; x=1798778238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=;
        b=JOMs1GerIVJI2hiOYimE1ofKirtbdVCLxmNN0n7PgNpgJKuSeUDQNIxJqZRJRTG8Wn
         ugbXiaWP78qgpmvpf3V7pWEZ5wTZbfOSDgIxdj8cSIW+M8cmxwttJHLTFbC3evO2Qyop
         dl7x27HgmA1ItkK6GymYxcsYsILpkK+UVCWQHjyQUOSK0aqNEweJEPz7D5Q2BiwH6m9Q
         cdxvg5xo1Up70lGGJdKDfN2MB8XdP3/ZC11AvxciyNgmLvZU2FEE6qII3BvM6QHKaDjq
         9lgHWwsIzPqgBB6RUjXUP/WZj3OTQjyOXRri8bexs6givevEy6iGaHNE+Lkhg+e4K8ao
         G+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173438; x=1798778238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=;
        b=j4UkKm0O6uPG9YbU73kiGpGRPZlnUkXBLF0BdXWr8m+oWLKqYgb7+r1zUgx9SgAUnA
         egdCxhCso+RddvDw8yV1A7f7Wy2BwIrBSjgKHS4A81JIDOgi2JnRaoLmgcbYcUumgvKH
         HVKbGwlBthKQFkblnUJyFCI4NIODZRQ6KRWxoyhuR98TNfJAa++qPnrHA7pRsrSGyeSw
         5u1pwxXONRI3QmitT1XoUdyBW+xfooNTcbC6C8DhDUHAEsEjOBcxwSjgSu3WKYta87z8
         w+sPXsjbmj4VpsddrGGweLOBV9GlhfvfoGWidViMheqsiELdpAtUooHD6OVajoa3q/s6
         Zm0w==
X-Forwarded-Encrypted: i=1; AL+hErEpe9fpB0IqIDAkRlpnUDueHmXdUZCga/LE0OSlnfMZ8r6I4x7EX1Dr1qghbsVITJoXVsTOXFd2+m1UfW5yTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG03ntK92P6FOBB1p1k2qARXNu8DzVFvanVACqpJ3T9puRIOw1S
	/UHGaGrOkr/lcfGcBHXI/x9NDJSzNM2fMGQrcoQZ76lsxROW1BC3twUlw1bBaZaqmNhVXB/SY1c
	TbjW9optSHtZNdJzyHQc8OjLGUxubhTZST3fAdPHAJbi80z8xO6Fdgm9hlq6cwtXXSUUTgw==
X-Gm-Gg: AZFdTZcTHuOWhNRwPsQTYReMGtzmECB9/ptTJbMMNlGx9QWgGBvBRCNyQd0Z3wUGDGi
	KtqPi9zZbBvX27KluOpkIPZx5yg8NpG7VqTJzXYwfvInFJRE3BK/yBKE9cop3okpQUjc2SETuht
	95YxsvJVpXJEGvP2mDASPSECUcD9Rab48uEHF7Zlm2voqiSrkD8WpKT/qhIpDmr5gBsPa9ObUN0
	8w4VHC9Er4zuc+Oam42LuMH7q+8KnV3i2J0wtUJvDoj1gdhBSJNNGmn4yydVb/vcgybYEwi/TkX
	CGCgkbXCaLz8C4/+LZEAXXK84rcQMuoE9mUYbHvDQ94nzLWluhNMY+RTeUqXH/v73yNFWf+ySy2
	CO0B3Pq8dDWJ1DlTMowHqtBxtB7eYxXzIcch0i8d1nMaHGhmf+6vsFMS5DC0rQc6KivPaEYEiE9
	9SzqQiUccfL8FtK79GDzJgbLk31rv+RnF1rftSgZAT5Q==
X-Received: by 2002:a17:90b:5543:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bbbbbcb68fmr8757083a91.64.1798173437710;
        Thu, 24 Dec 2026 20:37:17 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bbbbbcb68fmr8757065a91.64.1798173437161;
        Thu, 24 Dec 2026 20:37:17 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:16 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 3/7] wifi: ath12k: fix ath12k_mac_op_change_vif_links() for active-link updates
Date: Fri, 25 Dec 2026 12:37:00 +0800
Message-Id: <20261225043704.3915154-4-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-GUID: ilOKYZ4ILBccBSDYVriKISMcSeH5k_7C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXwGeF1+RGCzjP
 YBwIrjkoix7djGPH3X3TwGY015wKi0cavmw2KIOgBvP7tJxqBfDrk9yZtofjrQdJYtDEvk2mvyh
 Bve0YsYGxWvUjmtLP1aZ6U5EAgFFp7PKY9MqUL76OzCA9s3TWqdOCm+3UL1Ft6pT7ntZ6hFIbx5
 K+OfdMpMp4GGQI4UtCvO5yHUO/WdGPrjp13OGeErz3Nm2aC7KaxN7F+vvWQ6GHJmJm6Cl+mwUVa
 T6La1/hPnBVJmTTRjRppycYZHo0VUdORCQlJQiEjpSSWejZzkLcT9J3uI+b+KJjTZjws0AzIiYT
 7ooA3LB/5VDo4fUHcpGk5Bb8IqaKIZTGpx4jko74N6MgkcEs4g6WaGu9K1RbPQ3OugLjrPHsxvn
 HaBvf+uZioByk8tZHHofyS8KOlNI14yGowOQz/DSz6FU2rjg8AQf0jXP5xzxooaMPKblZg53Dhs
 wZfTlo0QbXgTLHb4ZhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX2xfPYMw1RFrQ
 cQ0Dv6EeCzjhz3Mn8HY6qeXNcpl6RQTZHqEihHavF/8jG1kpDNGFjDpG1Agi8HtzuHir3s7EgIi
 powFQmdjuWEchs05DLHYKHPI3SjfyLg=
X-Proofpoint-ORIG-GUID: ilOKYZ4ILBccBSDYVriKISMcSeH5k_7C
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2df2fe cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=iY5KbFySskYotYI1M6cA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

Currently, ath12k_mac_op_change_vif_links() derives the links to add and
remove from the old_links/new_links arguments: it creates a link vif
(arvif) for each link in ~old_links & new_links and frees the arvif of
each link in old_links & ~new_links.

However, mac80211 invokes drv_change_vif_links() both when the valid
links change and when the active links change. In both cases
old_links/new_links are only the active links, and for an active-link
change vif->valid_links is not modified. A link that is deactivated is
therefore reported as removed, although it is still a valid link of the
MLD.

To fix this, derive the arvif lifetime from vif->valid_links, which
mac80211 updates before calling the driver and which an active-link
change leaves untouched. Create an arvif for each link in
valid_links & ~links_map and remove those in links_map & ~valid_links.
A link that is only deactivated keeps its arvif. For a station, a link
removed from valid_links keeps its arvif as well: ML reconfiguration
deactivates the link first, so the removal is not reported to the
driver, and the firmware does not support deleting the vdev of a single
link while the ML association is up. On disconnect (valid_links == 0)
every remaining arvif is removed.

A removed link has no bss_conf anymore, so skip links that are not in
vif->valid_links in the change_chanctx iterators.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: 315d80be304a ("wifi: ath12k: allocate new links in change_vif_links()")
Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 35 ++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 3facff2b88c8..b018a2c8da36 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4498,9 +4498,8 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
 			       struct ieee80211_bss_conf *ol[IEEE80211_MLD_MAX_NUM_LINKS])
 {
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
-	unsigned long to_remove = old_links & ~new_links;
-	unsigned long to_add = ~old_links & new_links;
 	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
+	unsigned long to_remove, to_add;
 	struct ath12k_link_vif *arvif;
 	u8 link_id;
 
@@ -4510,14 +4509,20 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
 			   "mac vif link changed for MLD %pM old_links 0x%x new_links 0x%x\n",
 			   vif->addr, old_links, new_links);
 
-	for_each_set_bit(link_id, &to_add, IEEE80211_MLD_MAX_NUM_LINKS) {
-		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
-		/* mac80211 wants to add link but driver already has the
-		 * link. This should not happen ideally.
-		 */
-		if (WARN_ON(arvif))
-			return -EINVAL;
+	/*
+	 * old_links/new_links only describe the active links, so link vifs
+	 * follow vif->valid_links. A link that leaves valid_links while it is
+	 * inactive (ML reconfiguration deactivates it first) is not reported
+	 * through this callback, and firmware can't delete the vdev/peer of a
+	 * single link of an ML association. So an associated STA MLD keeps
+	 * all link vifs until valid_links becomes 0.
+	 */
+	to_add = vif->valid_links & ~ahvif->links_map;
+	to_remove = ahvif->links_map & ~vif->valid_links;
+	if (vif->type == NL80211_IFTYPE_STATION && vif->valid_links)
+		to_remove = 0;
 
+	for_each_set_bit(link_id, &to_add, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = ath12k_mac_assign_link_vif(ah, vif, link_id);
 		if (WARN_ON(!arvif))
 			return -EINVAL;
@@ -11766,6 +11771,12 @@ ath12k_mac_change_chanctx_cnt_iter(void *data, u8 *mac,
 	lockdep_assert_wiphy(ahvif->ah->hw->wiphy);
 
 	links_map = ahvif->links_map;
+	/*
+	 * skip links removed by the AP but kept until disconnect
+	 */
+	if (ieee80211_vif_is_mld(vif))
+		links_map &= vif->valid_links;
+
 	for_each_set_bit(link_id, &links_map, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = wiphy_dereference(ahvif->ah->hw->wiphy, ahvif->link[link_id]);
 		if (WARN_ON(!arvif))
@@ -11801,6 +11812,12 @@ ath12k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	lockdep_assert_wiphy(ahvif->ah->hw->wiphy);
 
 	links_map = ahvif->links_map;
+	/*
+	 * skip links removed by the AP but kept until disconnect
+	 */
+	if (ieee80211_vif_is_mld(vif))
+		links_map &= vif->valid_links;
+
 	for_each_set_bit(link_id, &links_map, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = wiphy_dereference(ahvif->ah->hw->wiphy, ahvif->link[link_id]);
 		if (WARN_ON(!arvif))
-- 
2.34.1

