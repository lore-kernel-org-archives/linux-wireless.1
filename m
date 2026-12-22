Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976325;
	b=NcLRCKts7F0Quy+i9gNFH69kv31l3z8QAZqU8vEdSAdyo3+L6UugUN5BsnXQGwVlR68o
	 ytTaiCY0W0QOsshf7qGKN3mqi9lqw4SN6NohdS6re3wH7CqpjPsCm3hK6s+JKoQPkdGET
	 TedIWx/wYpeRtbwLk69zyWdwC7ywq5/6+KEJl+EX8L6t8nGYyOAWj4UZNWtyaX1xv36k/
	 VEef1bQI+2JcKPwvYShDEYOH+9a3DiWoDnJ3ZQ3RshXcFNnqhaLRK3RbitCT8GzJBv7NY
	 W36HbH7vbjc0Ql7FjUZT+eElQoLJFx4gu7OP/0cT42dwS2zrM319JTWuXZgl4DSYhNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=;
	b=bE7/5o/tsGOh0bYwuWISUDNjoCmq8+PjM2jGy8DWypbh9RdpPDx0Q3yTDUJtWbfu4k+X
	 9KaB1wIZ8VJF2lPx8HX8hVfVYwgC1h4mMvznqcq6Rwfyn30wdFsRd33lcwAbXM5Y91LT2
	 JxkRgWdlLzzslrX/xK9F/wuzoblW6WwdVwuVVZt2izCGBPGoKRRALEYYd5pZgO6s1B85Z
	 ECEDKlEp7SpKRp/43laaWP3+COWx7Qenq0Lvt/2N2tjeK9QRiBjhYQLs47Y5gZ04VRyWu
	 qWMTRZ+xpKKanCZn4kwK2z2lE75C9ThsUOY83qnDvROVKnnX8Pf6eua5+L307daWWNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNDXuP6x;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A88606A33F
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A88606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNDXuP6x
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-7309ee564feso934056eaf.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976324; x=1798581124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=;
        b=gNDXuP6x7fmcUTSGpdJM/PJW3UsiGwCOsnpyKX5F2tAa3f5qTT4Xz98JFYLbW7jvuq
         OAwtwaDS+iYyFGjk/9GkuBtTg1k/aZakZ2wgg1UOYt7/6gQUcJ80Zircxw/XQFsYCAsy
         irkq9arb0pkTfq1rExU0CuVyT1GWzo093CzAQ7ClVLE/rD0A2DTIsvtaFqolaYVs7jzw
         q+gDlUCNDEhAu4rVy12BUTG2515oZedb7Uxz+p9WzRyg7TpemKOvEc1P1l9psQH39zy+
         il8nXEVp+D85LRZm2RcUG3kx5rC9LOSWUPCGflA0nRGb7Cc5boVtsDBw9Q859TsRQudm
         Qk+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976324; x=1798581124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YRw+yL7UHgYFxw8cIxGiA19+ZbLOvtQjMGNay76vWBk=;
        b=IzjMrWijneQXxNh2+KEoRgPnvh/AluZxsvVH9dyJ1X+4pBug5QZGyPkSSZggdI4Y7+
         TZAkI1Hz8wImMW43bAaUttK40p5tg9YMvFWZZB99t1j4UKikM1mTJs/m0I8BwFuI7/b5
         Id9z3PvuddWjcw5M2sfxDV7f/FmuMfr86Z4jWgHyH7rhlUns0BWpoSWK9uonHUxym1a6
         RcLODRmY0cTm1OfQI1bbjA+geIsfuZTsAm2fgs0MQ3vyR1MihJHSNEREEovCirnS4zEY
         04gDwX4J4Sa5zDLclXK9D6++HAnm7aSZno2z5dVgr6+jfYN2250V+jdPhAnF/WdEhOfv
         SmTQ==
X-Gm-Message-State: AB4q+uGWFmVUH2NW2JWbwVQpeqoSS8irUmX5LgUdYfK3Qo10zMHm4q4c
	tE+uaGbQt3TAfIKKy6vK7g0UsXX8V8EV18j8eTM1B/WEmn2nraAbY16M
X-Gm-Gg: AZFdTZdZt+W4xFgKTBT6oEF88Ib+g2Pfavq2paMTSatV0sGWRDD0SV4LXE7FuxkXVfx
	drtc/G/d6DADJ7D2gAAsXVnKcFxn5TNmW5AmYSyhtNLnzP9b9ly8vrOn9+ChrlozbcduuEIqDhH
	3pgVhFZRMyp4YVx36wv/WG4f0gbncOyTw0PcRd7OvcOds5ijFGsu1s2rv3jqQEKZ03iydDsJV+R
	P2A76LigkQqhFo5Hu6uZx9x6fgh2c1tp2SvDBE/NTfelmBp+JH0E7XXTtSZobiKxJZZt4LPXamO
	Nvv39O6uTUb2JD5SBP1mCj3znw0XHQe1eXdiufYqvVHfrCq1I0vqS0ShI5vLhYiFmDkWmUHh2KU
	sbHyIMvHB25zUG+RuRUkLHayDdmz/lLr1WsuB/3vbUdPV2oRBEhl/DF+qw4cu6K1G3gG8QVlgLx
	iX4iTVfGDdIjWqovMFM4teL2oZDcXxXcUgaM4Nesgi1Y/rgooX3pjNMMkKT/TsfHWWuN/oZAyMl
	WniWloZzcCTGbt7lg17cB+NgW/lVzghMSP3ZR4gXNq1knq2neW8P2mys0RgS/DPPzQkU8VVaNVJ
	Tqk3sC5R/TyviiCLaTUnPC1C2HvdkIlH51wgvsdf7+/TVPZz2vJ8aNseALtIPBn4GmVN9m5SWHm
	lqeav0S0xv9LjgpmIgvNOjUknCVd+j4eva+AnVQHOsv+/ikeSZSo0jrwUgwT9
X-Received: by 2002:a05:6820:16ac:b0:71a:de33:9235 with SMTP id 006d021491bc7-73ac6865f21mr2240039eaf.42.1797976324163;
        Tue, 22 Dec 2026 13:52:04 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm8173085eaf.4.2026.12.22.13.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:52:03 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-current] wifi: ath12k: bring up the right vdevs after CSA in the MBSSID case
Date: Tue, 22 Dec 2026 21:52:00 +0000
Message-ID: <20261222215200.2692079-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When the transmitting vdev of an MBSSID group gets its post-CSA beacon
template, ath12k_mac_bss_info_changed() walks ar->arvifs to bring up the
vdevs whose VDEV_UP was deferred during the channel switch. But the loop
passes arvif, the transmitting vdev, together with its link conf and aid
to ath12k_wmi_vdev_params_up() instead of the vdev it iterates over. So
the transmitting vdev gets VDEV_UP again for every waiting vdev, the
waiting vdevs themselves are skipped, and their is_csa_in_progress flag
is cleared anyway, so they never get VDEV_UP after the restart on the
new channel.

Pass arvif_itr with its own link conf and aid, and only bring up the
vdevs whose transmitting vdev is the one being handled, so that a
waiting vdev of another BSS on the same radio is not brought up with
this group's transmitting BSSID before its own template is installed.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that builds a radio with four AP vdevs
waiting for VDEV_UP after a channel switch (an MBSSID set of three and a
separate AP) and counts the WMI commands in place of the HTC send
function. Without this patch WMI_VDEV_UP is sent four times for the
transmitting vdev and never for the other three. With it each vdev gets
exactly one.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 7872e7cb3c06..0b95f4bc97b3 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4850,11 +4850,19 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 			struct ath12k_link_vif *arvif_itr;
 
 			list_for_each_entry(arvif_itr, &ar->arvifs, list) {
+				struct ieee80211_bss_conf *itr_conf;
+
 				if (!arvif_itr->is_csa_in_progress)
 					continue;
 
-				ath12k_wmi_vdev_params_up(ar, arvif, tx_arvif,
-							  info, ahvif->aid);
+				itr_conf = ath12k_mac_get_link_bss_conf(arvif_itr);
+				if (!itr_conf ||
+				    ath12k_mac_get_tx_arvif(arvif_itr, itr_conf) != tx_arvif)
+					continue;
+
+				ath12k_wmi_vdev_params_up(ar, arvif_itr, tx_arvif,
+							  itr_conf,
+							  arvif_itr->ahvif->aid);
 				arvif_itr->is_csa_in_progress = false;
 			}
 		}

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

