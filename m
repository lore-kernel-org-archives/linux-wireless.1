Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.86.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890159;
	b=QfmyLadIN9h5HtxQjyxK4jhcZ51DyC1H90qcILFl+RUye0KxHSYNBkPcyItY8BE8rjw/
	 Mrw8pL+qdMYH5i3PJ6Hz+Mg1TZIM0+4fo6M6mDB4pxH9vyvHl/XaEhqWgojq3BVxuURDV
	 rrTNbNf3hnFGpZgEC/pAack2WOcj0U9mx4CBB2V6xbxMPPjT/1+5ebKlFD+QeRK8Qkjdm
	 VBTbbksHnVOM/odxbbdTxZb85JXxZoxnLYTrzo6qrVUmA/mHNb+l7bN7GwqVhY54Np+eV
	 1/DGCukKsFDmGfE/eskKVbgPDFUTzQkqnu61/adKhyTi/AmMDWY0yYm2BVInc6hLVQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890159;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer:
	 X-Last-TLS-Session-Version:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=aeIOnsdQ2ZgHMH5C6V5seZP2VO+RCtI8u4XmwOR/ehg=;
	b=v31KTbXY1fUcVvwl/WZEQ1QuP8/BR46TNA1dXAAzlhOSDLvIMaPa7lP6rT/a3vGRYjAC
	 rZhhtpeaW3Z5dTuIThhgGODFc0kf0KSYHHHJOk9F20blNSM7Dn8tpXUYZSz2mHIAE+nxe
	 1zWV9uhQlTY58rK/t+5Oxu7xH37F3XLbVaxX+PWz2xicCUx32EcYGreZ0LKDdB1QT+9br
	 arNzzUqU3zZ9VqsSJA0vKU1hmPlyni1yu4kr62w45QMf4a4awYDjRvt5xzHwj0TGi9Azx
	 LqC/AfLetwWu34W1SVJAgsaafwi0tw708oEuQ3ZvoUpb9Gu1+WYgKSRmwSSvvWqZMFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=domov.de;
	spf=pass smtp.mailfrom=em697561.domov.de;
	dkim=pass header.d=domov.de header.i=@domov.de header.a=rsa-sha256 header.s=s697561 header.b=Ubm1SxIB;
	arc=none smtp.remote-ip=158.120.86.168
Received: from e3i680.smtp2go.com (e3i680.smtp2go.com [158.120.86.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A85606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 11:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=domov.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em697561.domov.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=domov.de header.i=@domov.de header.a=rsa-sha256 header.s=s697561 header.b=Ubm1SxIB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=domov.de;
 i=@domov.de; q=dns/txt; s=s697561; t=1798890150; h=from : subject : to
 : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=aeIOnsdQ2ZgHMH5C6V5seZP2VO+RCtI8u4XmwOR/ehg=;
 b=Ubm1SxIBoTiRDG2oc8p9okzQb/KmbL/lEkYyUso7rf2wC2d2sVQ8WkwXBN4FZVE/wkMyx
 QuDhSk9BMv/1Gn7cXlsJYacMozyfOYfYs2U0NZAlQ/kTe4MEZ5JtO7uV9tdkLx7q69cr3hn
 rwBmirRzThqBjjaJkF7v/CnL7Eq/8H8gV0GqH2k49QKwjqKt3KziLjDX2TVeSRJJRiRJ3ON
 1S50xi4xZs0mpPkSg8icvIWXHRgF5G2vz2x6jqvjXuz7AZbdj+MUhvkLeXAkIvl3O6IW/xh
 vonDh/G9qe4gRtYjuSr4gfow4WzvZmk6fGA7jK+bHXzBE4re7bklO5/Qd/5g==
Received: from [10.240.241.197] (helo=mail.domov.de)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <ath11k@domov.de>)
	id 1xjxVD-AIkwcC8oxA1-XS7G;
	Sat, 02 Jan 2027 11:42:28 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 88F9343FD1;
	Sat, 02 Jan 2027 12:42:24 +0100 (CET)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: ath11k: 802.11s peer stuck at 1 MPDU per PPDU until DELBA 
 (IPQ8074, WLAN.HK.2.9.0.1-02146)
From: Andreas Ufert <ath11k@domov.de>
In-Reply-To: <C98FFCD8-EEAE-4355-BF18-0FE86D3D623A@domov.de>
Date: Sat, 2 Jan 2027 12:42:10 +0100
Cc: linux-wireless@vger.kernel.org,
 fmaurer@disroot.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1683C32B-8386-49BC-AAB5-05FD3FC643BD@domov.de>
References: <47133D6D-8DEF-42DB-A432-095B8DDF0974@domov.de>
 <C98FFCD8-EEAE-4355-BF18-0FE86D3D623A@domov.de>
To: ath11k@lists.infradead.org
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-Last-TLS-Session-Version: TLSv1.2
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 697561m:697561a_MogmP:697561sOu6w9NKWM
X-smtpcorp-track: zr-w-Pfin3EQ.umzLKZJRL6Hp.x4qJbwUslAE

Hello,

a follow-up to my mails of 11 and 13 November. I now know why the
link stays slow, and have a mac80211 change that repairs it. What
makes the sender lose its block ack session in the first place is
still open, and looks like a firmware question.

As before, I am not a wireless developer and relied heavily on an AI
assistant (Claude) for the analysis and this mail. Please correct
what does not make sense.

Setup as before: three Linksys MX4200 (IPQ8074, firmware
WLAN.HK.2.9.0.1-02146), OpenWrt 25.12.6, backports-6.18.55, 802.11s
with SAE, channel 100, HE80. R is the router, A and B are the APs.

Why it stays slow
-----------------
- The sender loses its TX BA session for one TID. The receiver still
  has the RX session.
- With the next traffic on that TID the sender's firmware sends a new
  ADDBA request. The dialog token is 1 in every RX session I recorded.
- mac80211 on the receiver takes the same token as an update of the
  running session. ath11k sets SUPPORTS_REORDERING_BUFFER, so there
  is no tid_rx to compare the timeout with, and the request is always
  declined.
- The TID stays at about one MPDU per PPDU until the receiver tears
  down its session. That is why the DELBA cured it.

Florian Maurer described the same receiver behaviour on 31 December,
there after a firmware restart of the sender [1]. I found no firmware
restart in my logs, and the peer links stayed up. So it also happens
in normal operation.

With a local patch the receiver stops the old session without a DELBA
and starts a new one when the token repeats. It does the same as [1],
but only for SUPPORTS_REORDERING_BUFFER. I have seen the objections
to [1] and do not propose mine for merging. iperf3 on the affected
TID, before any DELBA was sent:

              links   Mbit/s                  MPDU/PPDU
  unpatched      76   18-54 (median 29)       about 1-2
  patched        14   369-694                 15-27

I have not tested whether accepting the unchanged request without a
restart would be enough here.

How the session gets lost
-------------------------
47 events between 13 November and 2 January, on all three receivers
and on TIDs 0, 1, 3, 4, 6 and 7:

- In 43 of them both other nodes lost the session for the same TID
  towards the same receiver together. In the last three events I read
  tid_flags every 5 s, and both senders changed within about 5 s.
- Traffic on the TID is not needed. In several events the senders had
  sent nothing on it for hours.
- I found no link to load, time of day, uptime or client events.
- I could not find a DELBA. A fourth device (QCA9984, monitor mode)
  recorded channel 100 during the last four events. It picked up the
  DELBAs I triggered as a test, but none at the onset. In two events
  the sequence numbers of the management frames from the receiver to
  both senders continue without a gap across the onset. It cannot
  decode most HE data frames.

On the sender, tid_flags go from 0x101400c to 0x1014800, the same
value as after a DELBA from the receiver.

Questions, mainly for the firmware side
---------------------------------------
1. What can make the firmware drop a TX BA session on an idle TID, for
   two senders towards the same receiver at nearly the same time?
2. Could the firmware send a DELBA when it drops a session, or use a
   new dialog token for the next request? Either should let the
   receiver recover without a change in mac80211.
3. Can the firmware debug log (fw_dbglog_config) show the reason on
   IPQ8074, and how would I read it?

If you see the same symptom: on the receiver,

  echo "rx stop <tid>" > /sys/kernel/debug/ieee80211/phyX/\
netdev:<mesh-if>/stations/<sender>/agg_status

restores the speed at once, until the next event.

Correction to my first mail: the 11 Nov occurrence started between
13:17 and 14:17 CET, not between 12:17 and 13:17. The probe times
were in UTC. The flat 31-32 Mbit/s at 12:42 is an hourly transfer
that runs at that rate on a healthy link too.

The recordings, firmware counters and the patch are available on
request.

[1] =
https://lore.kernel.org/linux-wireless/20261231115241.1862098-1-fmaurer@di=
sroot.org/

Thanks,
Andreas Ufert=
