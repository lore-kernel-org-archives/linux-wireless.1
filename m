Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311004;
	b=cYDX3TxxK2VNRH6nQdDLo6Pkb2cNBgbDuO2kNaz52UHHM5/fTMKZW0XAtJDR5eIQRQzQ
	 vH2s+UQp2O45WxuI4WPaKkU41pjQuHGbV9klEZ9tgJlPOnk4bi4N62dmt9re7KVDIrsXD
	 QVgwRNpkaxESDClt+QMfSzllFqMLhILn85/U1hFdEUY6hqrZ8Eb0wB4uueDFq6kXqV7L8
	 T66w7zkAIpqFcIZ/NBXunyNvxyIFBjVm+ynE7q5kBIE0jg6Gl/SCsuv4GoWsdLc3vB64s
	 Y1/ykLxGzdfpKx2x4zHs9Yv1HHlZEK7g8UE41aAc9I3QDBXTqZQKLfzos9CcYdE4XsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1a+qkJ/TKQRYT5qKR0s3CwOMfLlRPfcBhrTnV5me2Lw=;
	b=WzeKp4Sp76y0isb+MEcu9rUPYcD36Q8UgtSRIceo+SBuQmBe/xa6dStw6k+u6q92D7Wb
	 TqFOvvwH4bE8fcZehLQmmYPlKQjCg5EBg5ggtH87Jtx5TIRn9nxRPSN4ZzNC1e+b9/IiT
	 qz301kavkvGYa2pUhUDD6HbZgBxQLIZ7r+SYyYzD5M/9oACkLCJr1LVlagAIe78i1XfRa
	 VR7EcjCj3AFlFYEIqZvusgkOvS4sl+hPqf+EP4eIcNURbvQ49CR8jZXb49yBe8h0BPM5S
	 Leadn/omZqbcLIA45iLl3SU9lABHTdF65wsjnw92YaI2O6MRziq/Pxr7eUncRkhdkHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getfabric.com;
	spf=pass smtp.mailfrom=getfabric.com;
	dkim=pass header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=aAmxfDKX;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0269606A330
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 15:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0269606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getfabric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getfabric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=aAmxfDKX
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so99102245e9.2
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 07:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=getfabric.com; s=google; t=1796311002; x=1796915802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1a+qkJ/TKQRYT5qKR0s3CwOMfLlRPfcBhrTnV5me2Lw=;
        b=aAmxfDKXq0K7TqIK3DuQEf0Orh0w8mCVhzKuI6+SqM4WSztLWIp+ojVC1hz7UvYMIv
         UBWGdD2upfq5ovUqEM6tuoy/h4vr4RXTgB71/4ZU9m6B6hLhy8Zem+dwpCnLYJhVM8oz
         rW/Pzpd2imkDLQPF39O2q/0NUrPi5szB7Gz4JjV+sq2N01WFK3zW9Ib5UNA3LUZpPFKC
         AES3N0lP5Pq2RHdLO2y+xfvq46Fc/xnthdVdnPPrI3jb7yKO/aih/hQavbLVsgYU995o
         03bqPCuue3cJSpEnmI0pPxGcA1Bphqb7UlE8VzXvPwTyGp3Gdw7WmbHiG/I0Tkm7HII7
         wExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311002; x=1796915802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1a+qkJ/TKQRYT5qKR0s3CwOMfLlRPfcBhrTnV5me2Lw=;
        b=HTsRmX3iBaWCS4PCXyy5bXP64dv20Gpo2Nlud3g/51+XIowHjcQ0IaIqi8y/ylKkIQ
         f6i36GgS2qkV6SlNADaHy1sV5kqfSGiEGUoXP/2Ef65/40Qxz/SJRKVJ2cdOyluY/W/B
         pJi9+q2Nkd3ho/FfZCbintxP7XQLFkJlayeJ0HqER9kbIJhcGLGHZ2q9LTOW6dq82xmm
         YRtg+TvE0ZEHchjsIg1kS0MAL+rxDQ2eCqgwrcq+HgHwWQsetn8Qc45+TiQ0UG6fg1ND
         WcPSuDz0kdLhBgz34aRhIpS7vglwuzuv9J51gIYEI0AeeK59Sz+tR3TMdu144ivtejf+
         wiwg==
X-Gm-Message-State: APuU4Z+Tv4Ker/T02YotxdCxidGq08BTZnP81Gm1h1DJrWhBZclnoR0b
	XtP16isZ/tCxEUpN96eB03Wp6dlkrT5EcypKWK+iSbgcQtByeYVn357BpvG5aIVUmr+GoTi3ZFP
	R9ttPa4Q=
X-Gm-Gg: AZFdTZdeJ+jXbzyU97BVNLkIM3fLhGyp2qHxpbv1R+BeJWsjifPK4wJIWqdN2vkDyK6
	e82+LIjwQmWwBv1ca5IShKGmPJVU6Fs8+PsfaH8pWrp1mlFipSiiPj4mXZLCYFwQ+IvQa7HD/eI
	L+eGBO+snltsMgbU+2GnGfUai9n5B0BtBhbdltc+HF2ZmCzPZI7/NkwmUGtgEVqAIcc/Qay0bye
	xlxclvSDIBYtR6arKABwV+/CuWpjzYYFFp1WgvbIQx45t1Q1bCunt0nDeSWCoLb8T6f+1carO4G
	KIBNK464qnYGgDTcpzJLQf0XAhBPg2wxDzii51Zc/N4YrXqzK0kxZf8TBIQ+Ae7TWQR3hbo6HH2
	O2xGubOZlYlOY8pKeg2YWcfuH4RHHUhRlb4s1afvvMqwvwQ4WoqIiSMvs7wqhMbkUgz0nFTSnp4
	ju4ks09sGMzxlBZl0Yd/PF8fh8sSVb0xcBEQMThSghp4MYxRIEktd2Ld78Ous9IIf1dXz04BIvD
	Ir6oAAHvdEDVDMVU6Pb4Mjphny4ck0erM3dlDKjBzOWGYcBhS0SaEqjfRsaABa/2+yQuZ7gGK9H
	X8ModBXYWb4ruGdqZuFEr4GvI8veQb0xI6xAHaFluu954aLIV1ww+zyO9JOEBgZf1HzP1kII55s
	FtF0fmHxlwnKteVoNRKeDBPFaskF0t8mo9/8TFLFUdAfi4bXh
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr811924255e9.7.1796311002006;
        Thu, 03 Dec 2026 07:16:42 -0800 (PST)
Received: from LeavOa-P3591.cs-robotics.com (bzq-219-36-178.isdn.bezeqint.net. [62.219.36.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0070470sm85145125e9.14.2026.12.03.07.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:16:41 -0800 (PST)
From: Leav Oz-Ari <leav.oz-ari@getfabric.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Leav Oz-Ari <leav.oz-ari@getfabric.com>
Subject: [PATCH wireless-next v2 2/2] wifi: wlcore: don't report the FW RSSI average right after association
Date: Thu,  3 Dec 2026 17:16:04 +0200
Message-ID: <20261203151604.52088-3-leav.oz-ari@getfabric.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203151604.52088-1-leav.oz-ari@getfabric.com>
References: <20261203151604.52088-1-leav.oz-ari@getfabric.com>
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

For several seconds after association, the station signal reported by
wlcore is wrong, often far above 0 dBm. signal_poll every ~120 ms on a
WL1807MOD, 100 TU beacon interval, real signal -36 dBm (the first
reading is left over from the previous connection):

    after assoc   signal      after assoc   signal
       0.03 s     -37 dBm        1.26 s     -20 dBm
       0.15 s     -89 dBm        1.38 s     -24 dBm
       0.27 s     125 dBm        1.50 s     -26 dBm
       0.40 s      92 dBm        1.63 s     -28 dBm
       0.52 s      44 dBm        1.75 s     -32 dBm
       0.64 s      27 dBm        1.87 s     -33 dBm
       0.77 s      13 dBm        2.00 s     -34 dBm
       0.89 s       2 dBm        2.12 s     -35 dBm
       1.01 s      -5 dBm        2.24 s     -35 dBm
       1.13 s     -16 dBm        2.37 s     -36 dBm

This happens on every reconnect; the first reading can also be 0 dBm,
or -100 dBm and below.

The signal comes from the FW beacon RSSI average
(ACX_ROAMING_STATISTICS_TBL), which restarts from about +125 dBm after
association and moves 20% per beacon (avg_weight_rssi_beacon = 20).
It was within 3 dB after 15-21 beacons, and within 1 dB after 18-26
at 300 TU, so the time scales with the beacon interval: about 2 s at
100 TU, 6 s at 300 TU.

Best guess explanation: these are zero and the two limits of the
signed 8-bit field (-128 and +127), so they look like initial values
and not measurements. The FW is closed, so this is not confirmed.

wpa_supplicant's bgscan picks its scan interval from a single
signal_poll right after connecting, so a wrong first reading selects
the wrong interval. With the stock driver the first poll was wrong in
13 of 35 reconnects.

A reading that is too high on a link below the bgscan threshold
selects the long interval. This is corrected when the FW average falls
through the threshold and the FW sends its RSSI trigger: in 121 of 121
such reconnects bgscan switched to the short interval after ~8-35
beacons.

A reading that is too low on a link above the threshold selects the
short interval, and nothing corrects it: the FW average starts high
and never crosses the threshold, so no trigger is sent. bgscan keeps
scanning at the short interval until its own back-off, after
long/short + 1 scans. This was seen in 4 of 80 reconnects that scan
before connecting.

Leave the signal unset for 30 beacon intervals after association, so
mac80211 reports the last RX signal instead. The FW filters beacons,
so the driver can't count them and uses beacon intervals instead. 30
covers a weak -90 dBm link (about 26 beacons to within 1 dB) plus a
few missed beacons.

With both patches, no reading was more than 5 dB off in 20 of 20
reconnects at 100 and 300 TU.

Tested on WL1807MOD (wl18xx, PG 2.2), FW 8.9.1.0.2, on 5.15 with the
patches backported; build-tested on wireless-next. wl12xx shares this
code but was not tested.

An AI assistant (Claude) helped analyse the code and draft this patch.

Fixes: 0a9ffac09f77 ("wlcore: report rssi from roaming statistics")
Signed-off-by: Leav Oz-Ari <leav.oz-ari@getfabric.com>
---
v2: corrected the bgscan motivation in the commit message. No code change.

 drivers/net/wireless/ti/wlcore/main.c     | 14 ++++++++++++++
 drivers/net/wireless/ti/wlcore/wlcore_i.h |  3 +++
 2 files changed, 17 insertions(+)

diff --git a/drivers/net/wireless/ti/wlcore/main.c b/drivers/net/wireless/ti/wlcore/main.c
index 26aabf4ea..87396ba31 100644
--- a/drivers/net/wireless/ti/wlcore/main.c
+++ b/drivers/net/wireless/ti/wlcore/main.c
@@ -31,6 +31,8 @@
 
 #define WL1271_BOOT_RETRIES 3
 #define WL1271_WAKEUP_TIMEOUT 500
+/* FW beacon RSSI average: ~26 beacons to settle from its post-join garbage */
+#define WLCORE_RSSI_SETTLE_BEACONS 30
 
 static const u32 cipher_suites[] = {
 	WLAN_CIPHER_SUITE_WEP40,
@@ -69,6 +71,9 @@ static int wl12xx_set_authorized(struct wl1271 *wl, struct wl12xx_vif *wlvif)
 	if (ret < 0)
 		return ret;
 
+	wlvif->sta.fw_rssi_valid_at = jiffies +
+		usecs_to_jiffies(WLCORE_RSSI_SETTLE_BEACONS *
+				 ieee80211_tu_to_usec(wlvif->beacon_int));
 	wl1271_info("Association completed.");
 	return 0;
 }
@@ -5809,6 +5814,15 @@ static void wlcore_op_sta_statistics(struct ieee80211_hw *hw,
 	if (unlikely(wl->state != WLCORE_STATE_ON))
 		goto out;
 
+	/*
+	 * The FW beacon RSSI average is garbage until enough beacons have
+	 * been averaged after association. Leave the signal unset so
+	 * mac80211 reports the last RX signal instead.
+	 */
+	if (wlvif->bss_type == BSS_TYPE_STA_BSS &&
+	    time_before(jiffies, wlvif->sta.fw_rssi_valid_at))
+		goto out;
+
 	ret = pm_runtime_resume_and_get(wl->dev);
 	if (ret < 0)
 		goto out_sleep;
diff --git a/drivers/net/wireless/ti/wlcore/wlcore_i.h b/drivers/net/wireless/ti/wlcore/wlcore_i.h
index 5bdcb3416..6d9329e31 100644
--- a/drivers/net/wireless/ti/wlcore/wlcore_i.h
+++ b/drivers/net/wireless/ti/wlcore/wlcore_i.h
@@ -370,6 +370,9 @@ struct wl12xx_vif {
 			bool qos;
 			/* channel type we started the STA role with */
 			enum nl80211_channel_type role_chan_type;
+
+			/* FW beacon RSSI average is valid from this time on */
+			unsigned long fw_rssi_valid_at;
 		} sta;
 		struct {
 			u8 global_hlid;
-- 
2.53.0

