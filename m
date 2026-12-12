Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.2.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114871;
	b=ZwVxoKcL/IOEkMJwlDQ7BlXP5q6VdZy/bsG0fHlk/tTx9gqqxN9tW63k4q0j6mAVFiGG
	 gpZ3J8ENBASVP8zm+sXATCZ5B2OsDhPTenhRYaCQteoRaxHYCTrifZi0CkThDhyENzM7b
	 vXbSoP9Zv4p5y6t1kocSxPTtLGsHoPNQnMYpP5L0gULpWG5Q8slpjcPI9Uvi4AV5qNxp0
	 CTkn9SOJ8rRLBqXkijfqEOh+6CE7+cE328ZFpa0Gea1/KKApVipI/lECchNkHxPZGTX/L
	 cC1VDXhtzEqw0Uth7hIP33TQqwKHW/Kf+DZw7msCzR5oq5ZpkIvjdKvA8684DB3V9zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114871;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=p0dOqafoRSnPY8ZtRRGnxRFvBSDjTPLvGxG76aL0m8Q=;
	b=Y9okjE/5XPLwCCeimzrUZtW8GzPCBwlcvKSCXU4RqIgQ5S2VeF+AYrgO6vytmr5Bsd2y
	 ZsUEQi+b8FLlHwSy+xK7H1EUs8vEWqBRY6JxGTnF7Rolo0MW1iQasRWmZm5qD3U1C8Pd8
	 5FT8c9Jaaih30Ma9SQyqds0P6IAaaZqe/Knwurb49KPWwWAThoZOc9aoFAxBQu/UDmLvM
	 joARRY6AvvHYjSSnG2KFw+ble3utf78DBzEv8QwtX84aX2jAVkhVTmlVm61mnWNDsyQKB
	 GfR70kuqUFb1c67vTHipZGDALSYflff1Xi99PXjsKE2xjANSKZh+gVUlzIXtlK+/6Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jxself.org;
	spf=pass smtp.mailfrom=jxself.org;
	dkim=pass header.d=jxself.org header.i=@jxself.org header.a=rsa-sha256 header.s=default2501 header.b=oxfpFRRi;
	arc=none smtp.remote-ip=188.40.2.6
Received: from www186.your-server.de (www186.your-server.de [188.40.2.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3F1606A329
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 22:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F3F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jxself.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jxself.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jxself.org header.i=@jxself.org header.a=rsa-sha256 header.s=default2501 header.b=oxfpFRRi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jxself.org;
	s=default2501; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=p0dOqafoRSnPY8ZtRRGnxRFvBSDjTPLvGxG76aL0m8Q=; b=oxfpFRRixNaDYjlN0FF/fk6kry
	Vtl0uNgiZA03fvPZ5QFaX5TwDhQvxqf/mIM5CiJjhZbVek6ydVR2D2u1eXPEXb8H2Gk3/kKPNe8SW
	k4SBWAtVhvDH6TeM0B1fu/rV/tUx3tsPvl7MQFHisKJPo6l1Wt0soOQxPIQMWJfuQaSreO3A3gjUO
	lV8ZWrIA/r/qnxX/iqeAiygXCeurTpWydoQteZhW0VvmB2Tsj2lfV9rV3+wFjMpU1F/Y3WvgSFtUA
	3QO2oeRVeHUkPoW3hPDhDnTM/znn7t9DmN9ENsK9CyTkCh6SZt2NF7K2swLmra0NKOrq42Z1SNrY+
	uNwnitgg==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www186.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <j@jxself.org>)
	id 1xcVfa-000Mo0-1P;
	Sat, 12 Dec 2026 23:34:22 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <j@jxself.org>)
	id 1xcVfa-0006ff-0X;
	Sat, 12 Dec 2026 23:34:22 +0100
From: Jason Self <j@jxself.org>
To: johannes@sipsolutions.net
Cc: Jason Self <j@jxself.org>,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless v2] wifi: mac80211: wake TXQs of all ACs with fewer HW queues than ACs
Date: Sat, 12 Dec 2026 14:30:45 -0800
Message-ID: <20261212223046.1383048-1-j@jxself.org>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28209/Sat Dec 12 07:27:29 2026)

With fewer hardware queues than ACs, _ieee80211_wake_txqs() only
handles AC 0, but __ieee80211_wake_txqs() selects TXQs by AC. A
best-effort TXQ marked dirty while the queues were stopped is then not
woken, and its frames wait until another frame of the same AC is queued.

Single-queue drivers such as zd1211rw and rtl8187 use this path through
ieee80211_handle_wake_tx_queue(). Walk all ACs; without QUEUE_CONTROL
they all map to queue 0.

Fixes: 21a5d4c3a45c ("mac80211: add stop/start logic for software TXQs")
Signed-off-by: Jason Self <j@jxself.org>
---
v2:
- Drop the code comment.
- Name in-tree drivers instead of vt6656, which was removed in v6.13.
- Correction to my reply on v1: hwsim has no single-queue setting; the
  reproducer below needed a small test-only patch to it.

Found on real hardware, a VIA VNT6656AU adapter (vt6656, in staging up
to v6.12), on 6.12.115 with mac80211 rebuilt with this change. With
dynamic power save, mac80211 stops the queues for each frame sent while
dozing, so frames were left in the TXQ: worst of 60 pings 59.5 s
without the fix, 66 ms with it, none lost; 10 hours on two adapters
with the fix, no stall.

Reproduced on current code on wireless main (35c42b20ac87) with
mac80211_hwsim patched, for testing only, to one queue, no QUEUE_CONTROL
and 2.4 GHz legacy rates: two radios in an IBSS, one ping sent during a
software scan, 10 runs each. Unpatched, 6 of 10 pings got no reply
within 15 s, the frame still queued in TID 0/AC 2 as RUN DIRTY, and the
other 4 came 1-2 s after the scan had ended. With the patch, and with
unmodified hwsim (5 queues), every reply came when the scan ended.

In-tree drivers with the same setup, one hardware queue and
ieee80211_handle_wake_tx_queue(): zd1211rw, rtl8187, rtl8180
(RTL8180/8185 only), ar5523, at76c50x-usb, plfxlc, adm8211, libertas_tf,
b43legacy. I don't have any of those adapters, so they are untested.

They have used this path since a790cc3a4fad ("wifi: mac80211: add
wake_tx_queue callback to drivers"). None of them supports power save,
so for them the queues stop for things like scans, flushes and full TX
rings rather than for every frame, and a stuck frame goes out with the
next frame of its AC.

With one hardware queue, the loop now calls __ieee80211_wake_txqs() four
times per interface instead of once; with four or more queues nothing
changes.

 net/mac80211/util.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index abe3399d0c20..8a3ad23616cf 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -403,14 +403,10 @@ __acquires(&local->queue_stop_reason_lock)
 _ieee80211_wake_txqs(struct ieee80211_local *local, unsigned long *flags)
 {
 	struct ieee80211_sub_if_data *sdata;
-	int n_acs = IEEE80211_NUM_ACS;
 	int i;
 
 	rcu_read_lock();
 
-	if (local->hw.queues < IEEE80211_NUM_ACS)
-		n_acs = 1;
-
 	for (i = 0; i < local->hw.queues; i++) {
 		if (local->queue_stop_reasons[i])
 			continue;
@@ -419,7 +415,7 @@ _ieee80211_wake_txqs(struct ieee80211_local *local, unsigned long *flags)
 		list_for_each_entry_rcu(sdata, &local->interfaces, list) {
 			int ac;
 
-			for (ac = 0; ac < n_acs; ac++) {
+			for (ac = 0; ac < IEEE80211_NUM_ACS; ac++) {
 				int ac_queue = sdata->vif.hw_queue[ac];
 
 				if (ac_queue == i ||
-- 
2.43.0

