Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592877;
	b=m40HSv+gb4RXEs8KsuNl8SBF2nvwYJjiDeXyGEvMgP0ArhKfh3C0iSeDpRNIzDelDGZu
	 GwDuF8LFlCT3r3jy2mAC3Vxel3BBRMlNaN/wyAYStjlUqMYhUzFBj9GSY7Ek2gU39nb93
	 Bc4LKuOFeSqa/8hsJCiI8e3A9d0s+QNx/3vrFFtrODF4YBk7KkGpp8Y88tUUc4FPJbXvW
	 phnvKTWHqE47FIiDUOpYSogx+Y9zm0+EAaPtoaEiasWC+Mqopd+w51/c22W2wJa84Ylcu
	 Nf0wnABxCFCgk0hghHzRszwjaidsAYWVVnFPpptLM7pgtswcOvLXijvdwoxwk42ZEcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=;
	b=RRIiwG8Dh6JCK52LEh8l4sWGoig7/87TuzVMMwcsGHfmAzTpT70mw/QozSG2KOOAfwwH
	 G556++RGwL7NkxlBPaSD9uITva0aGp9FUmJP0LeVFK5eNNOWnhkF4kca6rYBr6+W8ULVH
	 QTHj+5sGXXEVE9OC1pV4iQ7jy3OI9wUO7SaYcZcVGGQu6AcuUfqUWKQzs/eLEw6VzRTNR
	 K3/8nM3lnkC8oTAqc5fz3mOc8malpKbAWwps3HSyvSMxu1AfGFbXPB14Ziix1fcsdpBPl
	 8QVL3oNtd3jwmavDeeAma3pnPA85n3xd5VhLdZrXVu07TscoXJdHdhKheuoBb4mmw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yzdppR6u;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D89D606A321
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 21:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D89D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yzdppR6u
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3354354a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 13:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592876; x=1797197676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=;
        b=yzdppR6u6kAdU513yW3aey4Ml71+KQodzwiiNbZIt+f3FfewbifgGnjihz/3ZuFFew
         C7qInnqcgP2s9Ve0F8wiMQ3Ib63Li1V2A5w+q4mVPPgBmAEZY02sQCp+HJeG2oaVV4WV
         pyoyO8AVt2Dxg1zJUp8P1sl2lx6yguNzg5UP6f2or1txwyqF3/ycQFyONPTJESNo7zOM
         4gY4ksdTnDqODSN42LORbHYsnGlnhCwpsQ53UNxHDzHqBd2cFLUU1Qjbs5a8QXP+UUoF
         biNfVE9RzIRrEuhTwj/5/uCHYM/8vu1yND08hzweYDjCvLVSw0XUBPji6BUnlkBMxhqu
         mA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592876; x=1797197676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=;
        b=JJIJBwmeXwcbNvua1klKJiAvmZqa93Fs3hwWfcFL93HzIu1aNpXrPsAqCD+4jcxVMP
         smOfjIrSUjzhxo+OTsKWW5rduCAsPqjYuWf9iq8PDYTXY2mN3VT2CyZe3yHYAylQTb49
         RDBlHbaamDGmBfj9tYmrM5WzmXARM/XxdL+nVOiD4AbOcH4mtrq9r7XrmmkBUH7AUttB
         8KbC43MXgRNo6LOtaCFf5GceJACEFbH+U3zZ/Ih3zrq/UrQ5aFa3Omwakt34G2C1crLN
         0F8K5Q+AHdjIwbz/AODai0IhkGCEmFlpUq+ziVZ017F1S3A5RRkjHlMwwjLqBO0bmuux
         9zQQ==
X-Gm-Message-State: AB4q+uFP5+qz022PgqVsZaIZOprP+1wpK98SZKvGzsFeB9ZdQG/enTDI
	Jveix3X7U8oKx4AwlpqEWwJPAAlnpMugbl7ynQabQIIf4PfvVd4KBCh7/dYSOTMzeA==
X-Gm-Gg: AZFdTZftHlmvQFO2qng3MFxFpEux7+gvF+ez5ggX+Qoa/ALAex+NwA6s/OD/aH5KHxa
	plGMfUG2/T2QL3x9dR5YZewezPHZ7FBwdCzQRmattyLRqr++XPgV9HQrbkWIH+31bcRlYqqVgry
	j1y5rGzsRzG6Qg0jFCQtfmpfJSVnaKQXKyGVdbClyIG8wwwiOQPcnWHkgymf3kwsrVCDtQC6yJd
	4g3mEWoApiBhIG6b3W73KAD08N1zXbdZKYCqn4ktf1R2ME9YpH2ja74NfP0pQ48JjMXyWnHKnRM
	YTymh1XUERieDW+hLmKasjMouZeKdHZY4+Q1g94ut5pl/Y+yUIFkkiiACWP4Dh/F0fLXgExfMVU
	ImGQZKi6hN+pkJJesSsGX8iaIiYau2QvA2rxUHcsyLrKpUa9/IHpCKn8JopAqBR+LfK/AE9XDnz
	D8mkuKdF7ok/fgIlaK+ZVQ7IufGHtpvHMOyIERgKlC1nsUxMUQOg36MPt7H+1rjPx9wkUxVH62X
	T+Mea4LZcIIQy+t78bEP6xhKi6BwrgQ4s7fx8U7dTuQmojUWunt3kh53rK0bios3dVyeA9p431i
	cEnHlMsuqbmFaI0niGN7tsJWJn9kfbzarPl5zFh3jw+JQS8GRlvFDWmuLH2Dzs60qLoitRfg1C4
	49Gulm/Ned/KvtxJlKe48c/H2HLFBNO+k3yOifH68XC1KBLd11vwzmYQ9pquZuWYCuJ5uyVfWvF
	vlwkQ1VqYv5V3U7DLI5DHfA8HY3ZfBf7/o1Dx3/bq3jTEZrmsuwMZpZQLTLRVvUCfk0vs2uFpCv
	a3oPEPtQM73KKWyj5Q53KEMku+pljNm5uhiqhyFlplNhiLdTV2q+zyHvktDFKr97+E3ZLqlpGgf
	/nlJltjgbV7glfCXbTHrUkdp6ye0Cz4IEuaB4AycJ6umkuRzCAyKWBUl4RFSbTkG
X-Received: by 2002:a05:6402:249b:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6bcc1e1be15mr3922654a12.37.1796592874841;
        Sun, 06 Dec 2026 13:34:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 0/8] wifi: mac80211: TSO and SG for encap offload, and the TID of 802.3 RX frames
Date: Sun,  6 Dec 2026 22:34:25 +0100
Message-ID: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Patch 5 lets a driver offer TSO and scatter-gather on the netdevs that
send with 802.3 encap offload, without offering them on the 802.11
path. ath11k uses it in a series for ath-next that lets the TCL segment
TCP batches, which depends on this patch. Patches 1 to 4 fix the AQL
airtime estimate, which patch 5 uses to segment a GSO frame for a slow
station.

Patches 6 to 8 count frames received in 802.3 format on their TID: the
802.3 receive path counted all of them on TID 0. Patch 6 adds the field,
7 and 8 fill it in ath11k and ath12k.

What the fixes for released code change:

- Patch 1: a station that sends at a low rate to an mt76x0, mt76x2 or
  mt7603 radio, which compute RX airtime over a whole A-MPDU, is
  charged a fraction of its airtime and gets more than its share under
  airtime fairness. Found by the hosted Sashiko review of v1.
- Patch 2: every VO frame an AQL driver (mt76, ath10k) sends at an HT
  or later rate is charged less than its airtime, so the VO queue holds
  more than the AQL limit. Found by an LLM review (Claude).
- Patch 3: an estimate of 65536 us or more is charged modulo 65536 us.
  Without patch 5 that takes an A-MSDU of about 8 KB to a station whose
  last rate is 1 Mbit/s. Found by an LLM review (Claude).
- Patch 4: on an MLD vif, AQL estimates with band 0. On a wiphy without
  2.4 GHz a station whose rate the driver reports only as rate_info is
  charged 4 us per frame, and on one with 2.4 GHz a legacy rate index
  is looked up in the 2.4 GHz table. Found by the hosted Sashiko review
  of v2.
- Patch 6: the per-TID RX MSDU counters of a station count every 802.3
  frame on TID 0. Found reading the 802.3 receive path.

None of them touches memory safety.

Tests, on x86_64:
- A KUnit test of airtime.c and of the encap TX path (not part of this
  series), 3 runs each of wireless-next, v2 and v3. wireless-next fails
  8 of its 10 cases (2 more need the fields of patch 5). v2 fails 5 of
  12: an MLD vif on a 5 GHz-only wiphy is charged 4 us for 1500 bytes
  at HE80 MCS7 and at 6 Mbit/s, where a vif on a 5 GHz channel is
  charged 35 us and 2086 us; a TSO frame the features accept still has
  its gso_segs rewritten by tcp_gso_segment(); with AQL a GSO frame
  without a station is not segmented; and GSO_UDP_L4 is accepted in
  encap_netdev_features. v3 passes all 12.
- mac80211_hwsim in QEMU with a local change that sets encap offload
  and encap_netdev_features (not part of this series): a netdev created
  as station, changed to mesh point and joined to a mesh, TCP for 5 s.
  No GSO frame reaches its ndo_start_xmit and nothing warns, in 2 of 2
  runs. A P2P client netdev has TSO and SG.
- W=1 builds of each patch for x86_64 (gcc) and arm64 (clang 21), with
  no warnings.

Changes in v3:
- New patch 4. Found by the hosted Sashiko review of v2.
- Patch 5 (v2 4/7): segment in ieee80211_tx_skb_fixup() only when
  netif_needs_gso() says so. Found by the hosted Sashiko review of v2.
  With AQL, segment a GSO frame without a station (group addressed),
  and accept only TCP segmentation in encap_netdev_features. Found by
  an LLM review (Claude).
- Rebased onto wireless-next 59b2054f5e1d.
Details below the --- of each patch.

v2: https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122134228.956044-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (8):
  wifi: mac80211: compute the airtime estimate in 64 bits
  wifi: mac80211: use the ampdu argument of
    ieee80211_calc_expected_tx_airtime()
  wifi: mac80211: clamp the AQL airtime estimate before narrowing it
  wifi: mac80211: need the band only for a legacy rate in the AQL
    estimate
  wifi: mac80211: advertise TSO and SG for encap offloaded frames
  wifi: mac80211: take the TID of an 802.3 frame from the driver
  wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
  wifi: ath12k: pass the TID of a received 802.3 frame to mac80211

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 14 +++-
 drivers/net/wireless/ath/ath11k/hw.c          | 25 +++++++
 drivers/net/wireless/ath/ath11k/hw.h          |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  2 +
 drivers/net/wireless/ath/ath12k/hal.h         |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 ++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  9 +++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  9 +++
 include/net/mac80211.h                        | 25 ++++++-
 net/mac80211/airtime.c                        | 61 +++++++++++-----
 net/mac80211/iface.c                          | 28 +++++++
 net/mac80211/main.c                           |  8 +-
 net/mac80211/rx.c                             |  3 +
 net/mac80211/tx.c                             | 73 ++++++++++++++++++-
 14 files changed, 243 insertions(+), 24 deletions(-)


base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
-- 
2.53.0

