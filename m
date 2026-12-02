Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796250238;
	b=l0OlerDUoEMOCnFjhvXJap1f0SFQT1egYjb/yFWSMGhjdaiQ5PYZp013EHVbRtNIC/SE
	 4esL4pg1txbymAIZcv50TLlE55e64+gpdIvXbiYz9vDV/g21iN6rbuO810Kimr3I4Nf4i
	 0jw7gXwXyoJMVlqxjXRKg55ytxPKJSUP0USVxT7wtAPHgQaGqJdsE86gaKk7rkbEwQnPg
	 +GG2XysjtTdHcEpL7RVdTFQ7FUf++Z1zO556v5UetCaxXCUlm//gQyr5P+CwKusN0xJZ4
	 9A/VcwsBviTQNrSpa2KDtyORjbumJo82iHh+JVmXQ85Y86m8eUQRF9lNi6WNAdyoYBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250238;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KrmYjmuaiFqzdfrlZpr/DE33BKk8M50K4Qs69pCrnXs=;
	b=horSeSrrRf1ZcVo5YMKcGOoS2kX0Rr0liskAW6Z5vHh9Mi4Z+Xcds8xu9/ihbsqJyHCH
	 sUqYcw/zwzwP8c3XzbGc9rOkDwWE1ZcNfDIRJPQAOzYSiPctglSmEW4ohwP3ZGqZIJep4
	 I4fMwvdP3ZQwMpvO97EXe1Khb9WfpVTPohZZul7sj7aB4aCzaon/qdbL8G93z7/UFXYkt
	 KB/Pte4hJJAA8hQ1aCsE1GsSzP9QLQSjd4ExjRpT0vVqEDrw6Z7czVAlAVlkPuAOQYZiV
	 4o1QxqUcYY8NMSfK0xj2fUVN7QqPJwLiZA9LocJnZvxHbh1NP3otF2C7sY86tbtmO+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoKi2Yrz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E557606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 22:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoKi2Yrz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796250238;
	b=ucVR/ikuizi5ndZoGdbDeDP/2vA2UnY3H6MSSSQN8BpzaNrVEzonb2Q7VMweQDQ+stHl
	 H99Beqkky2LiFDA29+4fQ7N4E7PaCRyjyLw+YkmQq3r9lYofhTS/DadZOlUBxREAvzEaV
	 +eaOe9wg3JAFTqqKDMI0EKmK1tSDUw4mXlrjiFg75aiOzZMflUwEcjJDZ2qzlpOEY2nsq
	 znIwBnvOQa4K7Tp7Qo5R6n0pPg74Rv/SJgTee3vb3/55Da84TDO2VoWuSSXeiPcssREsk
	 aAnCinkzdZ4m75IQR5fzB2qGRpTBferH5D3A/TIxFe4RO8vitpnyCO18fNGp0eqvpiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796250238;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KrmYjmuaiFqzdfrlZpr/DE33BKk8M50K4Qs69pCrnXs=;
	b=elsjV+uGZi/dEgzIXNheUD0bJp6rU7p2vZBqqyoa5VrqWNvA6TYKmAQy1c+OoPAG/XEE
	 wsy3Wuo/1ca8L1kLfHAYUACN6VpTpDw3NTinKw335OabAAb9u/ev95BtKAEBbl0wVsCIp
	 mKb8spViKabVkzh6nNFD9wF1iW2mp15kR5V/l2IehavgrwT5uzdOJpidh3TZOAWr1D2sZ
	 MADRD2qqB4yqfX/TalOPPzdTxrQ/MCaolbOXNjWszMLTnisueZT8vT0ktIa1a7l2d+JZB
	 a+qzS0ofKfxMYwI0WjF44samkXS5sOzMHn1jamLS0B+/cD5X0dNMGX/iOSjmrwlzdlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77B321F000C1;
	Wed,  2 Dec 2026 22:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250238;
	bh=KrmYjmuaiFqzdfrlZpr/DE33BKk8M50K4Qs69pCrnXs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MoKi2Yrzi2bG6TpYfSGakxMrxisH1+EU+3Q/4N/NyfS03UKxvVldvVsKgWKLC3fAR
	 idjD1Kb4N/XoEf5WaJc+/erZydujTiEmIe6N8WaCKNI0mXL7skE0xtm/YSLcqiirDw
	 ixK+6Jshpj53LgShDdyftbcO1bXZ174tMm3PSlGnZlGCQ4hKMhVdBl+Mpmd92edg3K
	 ArXymG0IiVzXbxDkt8OiUwOrlWN5WwrzLe2W78MdBn/+od/4te03087qrabxemoQ4B
	 KeQQw+7/bT6qhjjpZK8eWwD9i/l3y6x598Ge+ptOuRQ44iK+HXG/psr3Id0B6t7SHP
	 r2rB+pANhN5bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9D594F6AA;
	Wed,  2 Dec 2026 22:23:56 +0000 (UTC)
From: Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>
Date: Thu, 03 Dec 2026 01:23:53 +0300
Subject: [PATCH wireless-next] wifi: mac80211: reject invalid VHT rate
 combinations in radiotap
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-mac80211-vht-valid-v1-1-2309496c48a2@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBAAv0L27CZtRUS/YjyUspU1WEm3FhLC3
 6l6nExmVhCKTALXaoVImYXfoYA+VOAGGx6E3BcGo0yjjTriy7pWGa0xDwmzHbnHc03q1NSdby8
 eSjhF8rz8pjeYOdJIIhhoSXD/a/l0T3LpO4Zt2wFVVDBfhQAAAA==
X-Change-ID: 20261203-mac80211-vht-valid-74e0564bf89f
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>, 
 Ahmet Zeren <niko3x@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796250235; l=3612;
 i=niko3x@proton.me; s=20261119; h=from:subject:message-id;
 bh=IR1f45Nz2PGA1HJHq7aSvW9LwPZRyD2ecvo8o6U0Sc8=;
 b=Nf3h/3yu0bne6U5yXwyFp4If+SUiiza+oV6i3WwU0x9U+Fz4YqOMLDrvgL4hqr0JxxMS0jrEe
 Th/chXvlODUBK9lLiri+1smPazP4q1etCUrRnQ+2jRETIgYhDNoWeNB
X-Developer-Key: i=niko3x@proton.me; a=ed25519;
 pk=J4zNm2pudzQ/wF+pQ8xO+wW6jpcNa9EJ2C1g4DUAjhM=
X-Endpoint-Received: by B4 Relay for niko3x@proton.me/20261119 with
 auth_id=1575
X-Original-From: Ahmet Zeren <niko3x@proton.me>
Reply-To: niko3x@proton.me
Content-Transfer-Encoding: 7bit

From: Ahmet Zeren <niko3x@proton.me>

ieee80211_parse_tx_radiotap() checks a radiotap VHT rate only against
the TX MCS map, which doesn't depend on the bandwidth. Some MCS, NSS and
bandwidth combinations are not valid in 802.11ac, e.g. MCS 9 with one
stream at 20 MHz, but they are still passed to the driver as the rate
of the injected frame.

Check the combination as well, so that such frames are handled like
other frames with an unsupported radiotap rate. The invalid combinations
are the ones minstrel_get_valid_vht_rates() excludes, plus MCS 9 with
three streams at 160 MHz.

Tested with mac80211_hwsim at 20, 40 and 80 MHz: frames with an invalid
combination are no longer sent at the requested rate (hwsim sent them at
6 Mbit/s), the others still are.

Reported-by: Luka Gejak <luka.gejak@linux.dev>
Closes: https://lore.kernel.org/linux-wireless/179610495595.388673.1196096326230618192.rtw88-v3-reply-1@linux.dev/
Signed-off-by: Ahmet Zeren <niko3x@proton.me>
---
Luka noticed this while reviewing rtw88 injection patches, which now
program the radiotap rate of injected frames as a fixed rate, and asked
for 160 MHz to be covered too:
https://lore.kernel.org/linux-wireless/179614018753.510251.8580890911440773532.rtw88-v3-patch-1-followup@linux.dev/

The list of invalid combinations also matches the VHT validity table in
Wireshark's radiotap dissector. A VHT field without a known bandwidth is
checked as 20 MHz, the width the parser already gives it. The hwsim test used a 7.3.4 mac80211
with this check added; 160 MHz could not be tested there, as hwsim's
only 160 MHz range needs DFS, which blocks injection.

AI tool use (Documentation/process/generated-content.rst): the patch was
written with help from Claude Code (Claude Opus 5.5). It was asked to
fix the issue Luka reported, check the invalid combinations against
minstrel and the 802.11ac tables, and test it with mac80211_hwsim. I
have reviewed and tested the change and take responsibility for it.
---
 net/mac80211/tx.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index cb9ecac25a9..a4eb43d430a 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -2196,6 +2196,23 @@ ieee80211_vht_tx_rate_supported(const struct ieee80211_sta_vht_cap *vht_cap,
 	}
 }
 
+/*
+ * Some VHT MCS, NSS and bandwidth combinations are not valid, as Ndbps / Nes
+ * is not an integer for them, see also minstrel_get_valid_vht_rates()
+ */
+static bool ieee80211_vht_mcs_valid(u16 rate_flags, u8 mcs, u8 nss)
+{
+	if (rate_flags & IEEE80211_TX_RC_160_MHZ_WIDTH)
+		return !(mcs == 9 && nss == 3);
+	if (rate_flags & IEEE80211_TX_RC_80_MHZ_WIDTH)
+		return !(mcs == 6 && (nss == 3 || nss == 7)) &&
+		       !(mcs == 9 && nss == 6);
+	if (rate_flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
+		return true;
+
+	return mcs != 9 || nss == 3 || nss == 6;
+}
+
 bool ieee80211_parse_tx_radiotap(struct sk_buff *skb,
 				 struct net_device *dev,
 				 const struct cfg80211_chan_def *chandef,
@@ -2403,7 +2420,8 @@ bool ieee80211_parse_tx_radiotap(struct sk_buff *skb,
 
 			if (sband &&
 			    ieee80211_vht_tx_rate_supported(&sband->vht_cap,
-							    vht_mcs, vht_nss))
+							    vht_mcs, vht_nss) &&
+			    ieee80211_vht_mcs_valid(rate_flags, vht_mcs, vht_nss))
 				ieee80211_rate_set_vht(info->control.rates,
 						       vht_mcs, vht_nss);
 		} else if (sband) {

---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261203-mac80211-vht-valid-74e0564bf89f

Best regards,
--  
Ahmet Zeren <niko3x@proton.me>


