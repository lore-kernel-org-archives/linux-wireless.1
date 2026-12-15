Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342014;
	b=GJoEePyr8p4y7rifgzgjZ1PuPvn2hNbQEvfqnKX2hr/WjsMWbg3Esu57VHTjf5A/R3Zi
	 r9S1afuzKCo8Kpc2hbYTyMJTwvut9xG1hRBYmGoanwBDX2F951a1AMGdQglW7EnwoHpYR
	 2+JLBRcKeE2PG+uKwiPaZJQZRZw9Ov2LvGwVBDCAnvIeYCYBOe/V5thqZNcPu5i6z4DrD
	 DPY1UpZ0XI+ydxoyO82rHLMSZI75yVU0BhHnVnGbAdH26Fb/TtEmEy1Fy8dqutMRn22LZ
	 aivOXcJa1TSLgPPuAKmei9d5SK8TpW0FVHC0zhGw7xYTQzS/vJgBg1cT7u+4qtv13Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer;
	bh=56j3b6dLWzrgHAgFE9Yy6dieRPdza9HEGBxQ+tRtNAw=;
	b=QzHdzjon59X2gvZ2G2vgdJn8Fd4by5O6p0phUAZpLGLfz0tmM//GRos4P+VVE3mJj3r0
	 4XefEK/AhRH2D/tN24/DudbW1BN1rGToSsSW/UKcZNLOjbsdoTIrPKJ5Bd945jj3k2v3v
	 uAhajIovtreXKm3zjf0jnsDVovkBUSfEMgOBZEpxlK4wdCO6J8ZVwTMyH1AhViaZXDdFV
	 rYCpD8bj0zvsjVKAEm+RiH9zim43BkA0HEtvmIerE5oKbQJGP8NRGHV063zTU6v5pYzVi
	 6TLRVR4QgZPWrxGWo82saYJH8hJfl3BJLg6v1OBALLSfJOFEeOfEPRatuP2pf5Lp+Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mP6pBKv0;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4500F606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4500F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mP6pBKv0
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5364d86f7f0so8177051cf.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342013; x=1797946813; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=56j3b6dLWzrgHAgFE9Yy6dieRPdza9HEGBxQ+tRtNAw=;
        b=mP6pBKv0baoGkFEYFTO2y5MdjVYXpePAmnsbqdDgnF3zVnuP+akDclMUAFkqK94ELr
         Y3K/54CdqZR1JvHwff2PMxX30y10bC/HQI24Pnkmlu/59Lxwm7Pj+Va++cx6kFJNap3n
         zMX0IMLz2cymXNYtN5WEcaYgnl/8tH2att5oXXpvJH39/sgDsOpsinkMv4IpBAU7m0KN
         KWRRSSQM3guoPjaQ23GVdPOjxvCBX/AyuOSVlXjX0AX18YrEsozt8gyHTNxrIOZhHy9c
         IPw7aX4RlOSlMXTxu30s5Jmodw4MTn9SergLO5wfsma4GuVPmiJ9vC42Qac/m8IQTF71
         lRsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342013; x=1797946813;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56j3b6dLWzrgHAgFE9Yy6dieRPdza9HEGBxQ+tRtNAw=;
        b=AfH9FzowDM7aaTB8RT5pRVXtrSu+pAhe0VRYtK6dI0s2K0EKUSl4EosAxR90v10jp2
         Nk2c578IcmoPdYLxSlhDIFdLu6v8kysnX0atrHBkKPiwSxAhZqMsDOUoQxDF7KIcxXkq
         IIXkBTBT/q1XPgkzYiaM1IAjpPNW7k54Hz+wjfsFqpBH+rtp+CJWvT00euhpNe8YF4t1
         kTz+rUL0pX6advn6BT931h+2H3YABa2wuh3m7YGGVswvp9K1eV4d7GGSutDiF1x6AWtf
         XbwCD+8defYhl1VGRW56tB8FL3iD1dddVBOK0lIvV+A2TCCsoO4YM9ESlGO0sGj9f4JP
         BNdg==
X-Gm-Message-State: AB4q+uF1zXUt6zYhiZZ1H1yzMWQMcosqYv8gFgPnpqNatdBRNmkgUULh
	tT1/sSXgqyGZ6Yb296sf4RTNv3wV95F+9pk7WgKoNYkiAL8OJjk9/dbo
X-Gm-Gg: AZFdTZc9kehN9O16jvgCoNvwtPVxorTyY61tnqHIKdg3BG2sszuMZBUydY7n4yn0v89
	rAxTl7iQY0jxEyhunchhVEMie6rmZTrYOuHfkejVcLU7fC6vBg4DtlyYm0TgE8xF742GF2+5MOE
	/6URm6JuWVlz6ubyuH6hK458MnXMHIrGHlgukgv2z5Z/6Uf5sRThRIH9gY0I8rs+zHPU70FTYjI
	C5gJu3LmCJrCLHTzzUEbCLAdW0RTn6fNLc0YbaDjfiTakf0xhcIh5UMkSdirhGxsjShfy7n1XBt
	TuMwxs0P27nyLgrNwa4ou0cmVBjRx3PldR1efl9hv9ChgMbohOcWiJtEbMYa+0KLfZ7QytppysI
	IpIOr7r8V76wBrpKXAsXF4uvDmdChPs7sJZ61cQmKM0leYum3cRqkAh2N5hFvtunSIslff8QaVK
	pP9J8O/URTblhil7ETMSO4zPkBbj6qmQhq+ezy2ZCMd4HmgcIKzZ7Q3djM1d5Rg71Dpymf17RLn
	S6Uk6KlnH+NqB5ziRhIplfvZIDp/7w21oLJHr4uVP59FYawHyUCDtKcJyAMZJmvzZOz8F5Xn+jV
	/tG/dmMC/skHiJkQkGZVZBYhWMhcvyY5gOpqxZhsuTq4POvju8m6ivZ6EojELjvPrdW4WasiKhQ
	6hScYbE6IhCAjpm0500dSiUvZKItbMIV8HgZ8RloA+ZTFMQQk+KeAYs7rQ5aqjVunMjBmlNRIwc
	apMHWWO+5aTZVW9P6s6BXSo6cBRDObuvUo/g==
X-Received: by 2002:a05:622a:3cd:b0:560:2144:8d69 with SMTP id d75a77b69052e-5602fbe8566mr44177841cf.8.1797342012949;
        Tue, 15 Dec 2026 05:40:12 -0800 (PST)
Received: from smtpclient.apple (99-131-54-34.lightspeed.rlghnc.sbcglobal.net. [99.131.54.34])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603317a504sm11897231cf.16.2026.12.15.05.40.12
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:40:12 -0800 (PST)
From: Dorian Garcia <dorian.garcia@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: cfg80211: station stuck in -EALREADY after a failed connect
 (brcmfmac)
Message-Id: <E29A6224-50AD-4554-8EC9-85D2DE813269@gmail.com>
Date: Tue, 15 Dec 2026 08:40:01 -0500
Cc: linux-wireless@vger.kernel.org,
 arend.vanspriel@broadcom.com,
 brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com
To: johannes@sipsolutions.net
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hello,

(Resent as plain text: the first copy, sent a few minutes earlier, went
out as HTML, which the lists reject. Sorry for the duplicate.)

A station on a full-MAC driver that is connected, is asked to move to
another access point of the same network, and whose driver reports that
connect as failed, can no longer connect to anything: every later
NL80211_CMD_CONNECT returns -EALREADY, and NL80211_CMD_DISCONNECT is
not passed to the driver. Only taking the interface down and up, or a
reboot, ends it. I see it with brcmfmac on a Raspberry Pi 5, and I
believe the cause is in cfg80211 since 6.0. Three small changes each
end it here, two in cfg80211 and one in brcmfmac; I would like to know
which direction you prefer before sending a patch.

How this was produced
---------------------

As Documentation/process/generated-content.rst asks: the fault first
showed on December 14, when the device was asked to move to another
access point and stayed cut off until its power was cut. What follows
was then produced with an AI coding assistant (Claude Code, from
Anthropic), working on my hardware and at my direction: a first
diagnosis and change A in one session, on the Claude Opus 5.5 model;
the analysis below, changes B and C, the test scripts and the first
version of this mail in a second session, asked for an independent
opinion, on the Claude Fable 5.2 model. My instructions were, in
short: find why the station was cut off, prove it from the source,
reproduce it, and measure what each candidate fix does. The tool
traced the fault in the source, reproduced it, built each change into
the kernel and ran the tests reported under "What each did"; the
numbers there come from the event logs of those runs, which I can
provide. Change C has had no review other than the tool's own. I have
read the analysis against the source myself and I answer for what is
written here.

Setup
-----

Raspberry Pi 5, BCM4345/6, firmware 7.45.265 (28bca26 CY) FWID
01-b677b91b, brcmfmac with roamoff=3D1 (Raspberry Pi's default), so
wpa_supplicant does the roaming. Kernel: Raspberry Pi's 6.18.33, in
which net/wireless/sme.c is identical to v6.18.33. wpa_supplicant 2.11.
The network is three access points with one SSID on the same 5 GHz
channel: NEAR at about -30 dBm, FAR1 and FAR2 at -67 to -72 dBm.

How to reproduce
----------------

Connected to NEAR, ask for a move, a few times if needed:

    wpa_cli -i wlan0 roam <BSSID of FAR1 or FAR2>

On this network few of these moves succeed. About two in three (96 of
the 145 I asked for in the tests below) end with the firmware's
SET_SSID event carrying status 3 ("no networks"), and on an unchanged
kernel each of those locks the station. Abridged, wpa_supplicant at
debug level and brcmfmac's debug at 0x8400:

    wpa: CTRL_IFACE ROAM FAR2
    wpa: nl80211: Connect request send successfully
    brcmfmac: event SET_SSID ... addr NEAR
    brcmfmac: brcmf_is_nonetwork Processing connecting & no network =
found
    brcmfmac: brcmf_bss_connect_done Report connect result - connection =
failed
    wpa: CTRL-EVENT-ASSOC-REJECT bssid=3DNEAR status_code=3D16
    wpa: nl80211: MLME connect failed: ret=3D-114 (Operation already in =
progress)
    wpa: nl80211: Explicitly disconnecting before reassociation attempt
    wpa: nl80211: MLME connect failed: ret=3D-114 (Operation already in =
progress)
    wpa: Association request to the driver failed
    (the last four lines repeat at every attempt, until ifdown/ifup)

Why
---

References are to wireless/main; 6.18 is the same in these places.

1. The move is NL80211_CMD_CONNECT with a previous BSSID.
   cfg80211_connect() accepts it because prev_bssid matches, and
   brcmfmac starts a join while its CONNECTED bit is still set.

2. The firmware reports the failure. brcmf_notify_connect_status()
   takes the brcmf_is_nonetwork() branch, which only calls
   brcmf_bss_connect_done(..., false): a connect result with
   WLAN_STATUS_AUTH_TIMEOUT and the old BSSID. No disconnection is
   reported, and the firmware in fact keeps its association with the
   old access point: its LINK down for it only comes once something
   makes the driver disassociate.

3. __cfg80211_connect_result() calls cfg80211_wdev_release_bsses(),
   then, in its failure branch, zeroes wdev->u.client.ssid_len and
   returns. wdev->connected stays true.

4. The next connect has no previous BSSID, so cfg80211_connect()
   returns -EALREADY ("if (wdev->connected) { if (!prev_bssid) ...").
   wpa_supplicant answers -EALREADY with a disconnect and a retry, but
   cfg80211_disconnect() only calls rdev_disconnect() when ssid_len is
   non-zero, so the driver never hears of it, nothing clears
   wdev->connected, and the retry fails the same way.

Before 7b0a0e3c3a88 ("wifi: cfg80211: do some rework towards MLO link
APIs") the test in cfg80211_connect() was "if (wdev->current_bss)",
and __cfg80211_connect_result() had already set current_bss to NULL
before its failure branch, so the same sequence ended the connection
and the next connect was accepted. That commit introduced
wdev->connected without clearing it there. As of December 14 I found
no fix for this in mainline, wireless, wireless-next or the stable
trees.

Three changes that end it
-------------------------

A. Pass the disconnect on while the station counts as connected:

    --- a/net/wireless/sme.c
    +++ b/net/wireless/sme.c
    @@ -1582,7 +1582,7 @@ int cfg80211_disconnect(struct =
cfg80211_registered_dev
     		err =3D cfg80211_sme_disconnect(wdev, reason);
     	else if (!rdev->ops->disconnect)
     		cfg80211_mlme_down(rdev, dev);
    -	else if (wdev->u.client.ssid_len)
    +	else if (wdev->u.client.ssid_len || wdev->connected)
     		err =3D rdev_disconnect(rdev, dev, reason);

     	/*

B. End the connection where the failed result is processed, as before
   6.0:

    --- a/net/wireless/sme.c
    +++ b/net/wireless/sme.c
    @@ -837,6 +837,9 @@ void __cfg80211_connect_result(struct net_device =
*dev,
     		wdev->connect_keys =3D NULL;
     		wdev->u.client.ssid_len =3D 0;
     		wdev->conn_owner_nlportid =3D 0;
    +		/* its BSSes were released above: that connection is =
over */
    +		wdev->connected =3D false;
    +		wdev->valid_links =3D 0;
     		cfg80211_connect_result_release_bsses(wdev, cr);
     		cfg80211_sme_free(wdev);
     		return;

C. In brcmfmac, when a join fails that way while connected, leave the
   old link too and report the disconnection:

    --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
    +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
    @@ -6834,11 +6834,29 @@ brcmf_notify_connect_status(struct brcmf_if =
*ifp,
     			brcmf_net_setcarrier(ifp, false);
     		}
     	} else if (brcmf_is_nonetwork(cfg, e)) {
    -		if (brcmf_is_ibssmode(ifp->vif))
    +		if (brcmf_is_ibssmode(ifp->vif)) {
     			clear_bit(BRCMF_VIF_STATUS_CONNECTING,
     				  &ifp->vif->sme_state);
    -		else
    +		} else {
    +			/* a join that failed while we were connected */
    +			bool was_connected =3D
    +				test_bit(BRCMF_VIF_STATUS_CONNECTING,
    +					 &ifp->vif->sme_state) &&
    +				test_bit(BRCMF_VIF_STATUS_CONNECTED,
    +					 &ifp->vif->sme_state);
    +
     			brcmf_bss_connect_done(cfg, ndev, e, false);
    +			if (was_connected) {
    +				/*
    +				 * cfg80211 takes the failed result as =
the end
    +				 * of the connection: leave the old link =
too,
    +				 * and say so.
    +				 */
    +				brcmf_link_down(ifp->vif, 0, true);
    +				brcmf_init_prof(ndev_to_prof(ndev));
    +				brcmf_net_setcarrier(ifp, false);
    +			}
    +		}
     	}

     	return err;

What each did on this hardware
------------------------------

Each was built into 6.18.33 and run on the same Pi, the same morning,
with a script that asks for the move above 30 times, returns to NEAR
in between, and takes the interface down and up when the station is
still not connected after 75 s (120 s on the changed kernels). "Fault"
counts the moves in which the firmware answered the join with SET_SSID
status 3 while connected; times are from that event to
CTRL-EVENT-CONNECTED.

                    moves  fault  locked  back by itself
    unchanged         25     16     16     0
    A                 30     18      0    18  0.3 to 24 s, median 4 s
    B                 30     19      0    19  9 to 79 s, median 17 s
    C                 30     20      0    20  0.3 to 24 s, median 3 s
    B and C           30     23      0    23  0.3 to 22 s, median 3 s

- Unchanged: in each of the 16, ten connects were refused with
  -EALREADY in the 75 s, and the firmware's LINK down for the old
  access point came only when the interface was taken down. Down and
  up restored the connection every time.
- A: one connect refused each time; the disconnect that follows then
  reaches brcmfmac, the firmware leaves the old link, and the next
  connect goes through. 13 of 18 within 4.3 s.
- B: no connect refused, but each further join fails the same way
  (SET_SSID, status 3) for as long as the firmware holds the old link,
  which it drops 6 to 10 s later (34 s three times); wpa_supplicant's
  back-off after repeated failures adds the rest.
- C, and B with C: the failed connect result is followed at once by
  the disconnection, the firmware's LINK down comes within 20 ms,
  and wpa_supplicant scans and reconnects: 16 of 20, and 20 of 23,
  within 8.4 s.

The other 49 moves (deauthenticated by the access point, an
authentication timeout, or a move that worked) ended the same way on
all five kernels, connected again within 36 s. No warning from the
kernel in any run. A, B and C also build against wireless/main
(08d0d57c8b4e, arm64 defconfig, W=3D1) without a warning; I have not
run them there.

So C alone is enough here and leaves cfg80211 as it is. A works but
leaves cfg80211's own state wrong (connected, no SSID, no current BSS)
until user space asks for a disconnect. B makes cfg80211 consistent
but, alone, leaves the firmware out of step for seconds.

Questions
---------

- Is a full-MAC driver allowed to report a failed connect result
  while it was connected, without a disconnection? If not, C (or a
  better form of it) is the fix, and cfg80211 could warn, or defend
  itself with B.
- If it is allowed, should cfg80211 treat the old connection as over
  and tell the driver so (B plus a disconnect), or pass a later
  disconnect on (A)?
- For brcmfmac: is it expected that the firmware answers a join to
  another BSS of the same SSID with "no networks" this often while
  associated? I cannot explain that part.

I can send whichever of these as a proper patch, test other variants
on this hardware, and provide the event logs of every run.

Thanks,
Dorian Garcia
