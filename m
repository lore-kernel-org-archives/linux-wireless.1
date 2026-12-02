Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198348;
	b=SoHTRzgNa0t23DRbdTaGJA1c5beLGvgyNnk7qGp5kzKeRIv0qjMhbXUcw5LmSyR349p2
	 +FnR7iZ2FEAm8BJs4p45Gg+mL1uqkI2FhH9/FGc9V3hI5Tbo6oxb74z7jtJ8TbhMgHP4v
	 bShtL/lkOGblLiXoIXHQaZs5ZSDHkVIjqN3xRvgJ60oLR+qGn2UxPmmovWlmrHBxa5JDG
	 xoLwIhOa/RIksyhfZtFs5mHQ0gJxHlmnRyMa9ge01gVS9c1uOTjCuPOlbCoyb7iN1XS1D
	 Run69XsqrWKhZ9kbSrA5xCbmdnwyoeBZ/mRGyRp5a+9O11QNUxk1LAVUKlIHUu2YcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QK080KtEmKxSzXdGodtXq/PtoJkFLe5yFqvdQfGdKX0=;
	b=y5zPllGcTDLBqTzfKXhGvTlIbVySIKWqyaFbmGMhDRav0v+BD+vQLgEyOOT3hp4UFVP1
	 FF52qkflx+NkW3WaPXI+oR2JyCAOQMphkBni3cM1tDT7lH81DFTDTTBbmniJvdz0dvwjZ
	 x7rc/Gf0RIcJWyHcHsOCJtIiw3Ysva7SgsArN3JQSj3ats7H7wIbzjPg0o8IKyO/KHdkx
	 9+1xDLSYTg8NSHgD1Y6+LHFDfAQPmYgmDB5e2xNAp4McMIOxBlSy5zNKcP3vLJizSlnR9
	 At3uDerMnUNmV6AhD+Rl4UOJFzbJpqGk8CzWvnSdg0t5eQJ71VTGAfIz/7j+haOm7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FfoudEap;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qn0Q7d8G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81312606A333
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81312606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FfoudEap;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qn0Q7d8G
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6PF2382937
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 07:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QK080KtEmKx
	SzXdGodtXq/PtoJkFLe5yFqvdQfGdKX0=; b=FfoudEapTVzfwYWS2sx10IXJFgk
	5ObpUJuv8AsydT9Ds1cUdYZx7oxABDaD6tj2Rotzblq4dwxrZd8DaKVfYz/0ljqe
	4GcEpAueAIaFFidme3OziN/+x0yZeTBIyFL9ruS2lCPsoNlcTOk8PeH68ZSEmu9M
	48dEf174ZqgRNDH04+rSBA8tDEG8Iwe0BYR9LfiXenPSN/i51R9yzgblnALKFDhf
	PLSAARgCfu87zqcZhPj0m9M3MGgVkFdrNtxvht7f/wOm1jnCcfqtpTF17gtfp/KO
	7+5AG6lidSBngIhMGTUFa5D+aXUcmiq0NK/FmfdvwTPn+BQfNSgOWpmN4gg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9j6pj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 07:59:07 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd48746a49so7403031a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198347; x=1796803147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK080KtEmKxSzXdGodtXq/PtoJkFLe5yFqvdQfGdKX0=;
        b=Qn0Q7d8GPH/sV/ChbPG7KfhvbIRJ+jR6vsvG82s4XPr9oMAEKfX6pnKrMAwVZvW2HF
         aEX1WwRb47t78E8gVpRSofJnT2kVAWufHfNeUBQfrP2Iw+5XQ3uO1zCQSUYcfpWmArLY
         FdzlCH5suwJreaHkXIpXhtxdJK81qfbVqwFhgSc22l72VekhgVusGXJb80nMo0Yc7ugk
         ZqruzIrARlJNXGUPYcC2XcIc57MGmXhDYMZauYmSPZBMpwHbj1MinHMnmbBdQ+oOCrhA
         FOSD0DoNS3b4iBJokGc03U7hKXmdVnVg7QlpjbkXMsM7ffR58KRe7C8ISN+dHj2wp8S6
         amxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198347; x=1796803147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QK080KtEmKxSzXdGodtXq/PtoJkFLe5yFqvdQfGdKX0=;
        b=QMnGdcJfM9jHF+PoF3uR33j9cVHcWn2oJiM6pVGfk6IReWOkkIsyDwFcUhIouQe2Uz
         GZ3pkLD8ZmPXmudS/oVb2zhUKCwY39Jn37x9tcNlkKR5VPi4ffy7Gi/xY7sD0w06uD7v
         O5RhIz+IeojWHOTprnhJe6D8ygpbHGdlGdzfv1Uuif/QbbwTjJv71UIxhk1+9Sv4ZbYd
         TSHXjmLQC2UEWha6b39HfCpeBkidVu4MTkE84b20xUDrKyCdi62xwV92KFz9DNkJU4wI
         isDxHKVnyGJKJWUk71J6WhBtDxD/MSpc7UsEQOQsp40SDrSJZiSv/RgL3fMSzDhC4YaA
         QHEQ==
X-Forwarded-Encrypted: i=1; AL+hErETN7pCe64UACOAgKPIzjefE2LtBY9HH7nlZ/nZzbVBvulF2xycgqQKet5CFiBEgCzgXtlL1fbr+vdYhbiUbA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9FH2ZIe/U5rOnX8Ovf3yih5OuWOcugszFMGEAwZ7dOjjdUnxxC
	zKPYfhpwKJGC6aj4zrxNbVJPf2eFTWKOIF0gUSpWKx+uper2z5cgvhmhTvCm7t6k7G/EQjNMsCy
	i3qMjPFrEnhkqHtbJaTzqr6leQmnrPPHJRfXdbfeMK6F3XH3dvB7kD8kZJJJJB6+TMplXPg==
X-Gm-Gg: AZFdTZeTrwB0QjE/CkwJ94TfPD3i2RXPbva8JJ+MQ7+stuXfgCUU4rFe+/3+AbtcNnu
	1YmhnGKZl5o3uzN8z7tvBCGGxglby3qC7CSZhXvdZB4Y8z8ttl21HZuoViTqAU1Y606edtYoASs
	alOKEhRAS4SSsKo6uZCdyMCXRdKNzKylglo51M3j8zCCv1rNJdcJ6DslKoLrudoYX/YqNkDC10P
	6V1GKFTSwQoCdTNYJw1ucxrM5v0V3HFV+CoJXR2JbB0YOynh0CY1x8Ww9IiUlEiB5qODKJyrFiK
	c+S0WNV/ZBEftP9shiz+Q34uGjWj9xhLUdQo85H+wKLHqR6KO/BIAAhBRBcOtMTNu/mCAjsf/0I
	pVy7LgBVFpzjFrQpUkcXPi8xZ9bvFvpHgMpDvZGqCH1vdWCK0m2qMNHcp68x3B7IT5ZW6laE2VD
	6bVJs6Iy0M888XzlU3K+wNyqeSxEMMof0=
X-Received: by 2002:a05:6a21:170f:b0:3e2:b295:7678 with SMTP id adf61e73a8af0-4014c258979mr41418159637.50.1796198347038;
        Tue, 01 Dec 2026 23:59:07 -0800 (PST)
X-Received: by 2002:a05:6a21:170f:b0:3e2:b295:7678 with SMTP id adf61e73a8af0-4014c258979mr41418143637.50.1796198346571;
        Tue, 01 Dec 2026 23:59:06 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:06 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 3/7] wifi: ath12k: fix ath12k_mac_op_change_vif_links() for active-link updates
Date: Wed,  2 Dec 2026 15:58:50 +0800
Message-Id: <20261202075854.709417-4-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fcfcb cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=iY5KbFySskYotYI1M6cA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX8itpfy6WGJPf
 JUUkFRS39RFQD4MGODHCAoEPae3487UWVZCxoESRrJR3wEz9E5tp/cZh0X9gjj9bgIY07h12ZwA
 JNA5yQPPh1vGwiM4yiuI8YaqHniu0uk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX7rMIWjA8aKV8
 Faq90GXlLwJrtRdJ/RkF/g2lkRPgvXHm2lDnfe1rv9ISSu5PSQyQ971MjnAE9PtKiIUw3643dhb
 ug/5D/mjKrvpm2EUW9FJ4pE9oV27LErncqdQdlz6vETL0L2/CX2SaQkrzYtQ4ZxOT7M5iSbGGOE
 NNs06uBgXRbh5uUm+eH3CxcK9SDmwd7Y3FCCqSKaIM2rmwwG8kIgAJPah3qVwDO3Xul5FEvKLF2
 L7WeyDW80Fuz/O1OgynI7mfZyRn8dKr7EQk26ScZsrgaS8w128iMJHMwae+Rs6ThYfVzg5UckoT
 70XOpEbtyP+P5KQVIruwsf10x0wrXLwIOyHe5U3rXuvt3EuOIXNm8B7B0uBPFsuRp21mUHobkta
 nIaNqxTHNnk7gPsp6VMo5ylIiwOm0ha+T+B1ReIPUIQB+HveHC1FOH4nbH7prPoFJQx1ByY0R+4
 r105Ty5QZMu88+vDvEA==
X-Proofpoint-ORIG-GUID: Kjn0jzWopI5rSTUcUldT6J8saj4EaQxI
X-Proofpoint-GUID: Kjn0jzWopI5rSTUcUldT6J8saj4EaQxI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020031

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
index 0411e8a4e309..d454031a231d 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4390,9 +4390,8 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
 			       struct ieee80211_bss_conf *ol[IEEE80211_MLD_MAX_NUM_LINKS])
 {
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
-	unsigned long to_remove = old_links & ~new_links;
-	unsigned long to_add = ~old_links & new_links;
 	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
+	unsigned long to_remove, to_add;
 	struct ath12k_link_vif *arvif;
 	u8 link_id;
 
@@ -4402,14 +4401,20 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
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
@@ -11601,6 +11606,12 @@ ath12k_mac_change_chanctx_cnt_iter(void *data, u8 *mac,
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
@@ -11636,6 +11647,12 @@ ath12k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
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

