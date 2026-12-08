Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.228.1.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731387;
	b=UufLkzujZr/Wlcz2N18Y5Q/o4Vy9vyTBgfK8eamOHctYBepN9b6dRn83XD91gLkdK5ww
	 90ul8aZx6WQEDktiXjqDNcCxe5plvtM8xlJmkpimfCoLRi5Dwj8uF62lSAxHVs4icyrzw
	 +Bn5JzDYlCj3aEhPFGsfMxk+cIOoQp77Zi91kgTTF6A0bdnqO9fWy2gudCe466fqpXGVC
	 fqx7UoSIYlPfj5DBXehR34RUYUjFkUIklKS/r1S7KvUAQIFcVnlwvbig+PKmw6lY5MCPR
	 /ZMs3cr/laIrlIsXlHV+TfMnI5NvYCE1MOI8M2sLzleUDdu5FQLTcdSVIYNaFpwvY/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731387;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WPBemdiyQH2oHqxAV8rewA3PUQzMP7V/77IAT8Hso7k=;
	b=hwDCeVFJ4fIE5YY8igHk258rPXNSOqQBAeWgDVar6Vp9Dk3761rCmdE2wXPQ8CQn1LsR
	 uw9/SDS3Xe4pDo7GFVbxdCN+DDAjVHDhr482wBkPdyJFG+8CUAhjjB7lBdn66UQm5E6yA
	 TaNdn4L6wXFH+eOwRYi9Xwln6lcMAI6qolw0j5xHF/3YW0UGHFTajFkRONsDLJOuwyxGl
	 JxHKbHhbLi7cKBVS1OTxXgPGUus1xn6SPnblDiGj16f30hr4MHt6MVdG2uRLBNiO+bT5O
	 ZcgS8qMMMJ8YWcKzhT5FcAegn0CS+coJX6pq+zQ6ouJNQVWsdSMgOvOD7E00QALeTJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kernel.crashing.org;
	spf=pass smtp.mailfrom=kernel.crashing.org;
	arc=none smtp.remote-ip=63.228.1.57
Received: from gate.crashing.org (gate.crashing.org [63.228.1.57])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D457C606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 12:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D457C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kernel.crashing.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.crashing.org
Received: from [IPv6:::1] (localhost [127.0.0.1])
	by gate.crashing.org (8.18.1/8.18.1/Debian-2) with ESMTP id 6B8C2t753562790;
	Tue, 8 Dec 2026 06:02:56 -0600
Message-ID: <a7140bf0c0a8ed8e3b7f8c1d0a50bc416a8b762d.camel@kernel.crashing.org>
Subject: [PATCH] wifi: mac80211: keep the SNAP header of AARP and IPX on
 fast-rx
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Date: Tue, 08 Dec 2026 23:02:55 +1100
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.0-0ubuntu1~ppa1~26.04 
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

A data frame on 802.11 always starts with an LLC header, and the
receiver has to work out which Ethernet frame it came from. RFC 1042
carries an Ethernet II frame behind the SNAP header AA-AA-03 00-00-00
plus its EtherType. But an 802.3 frame that already carries LLC/SNAP
with OUI 00-00-00 looks exactly the same on the air. IEEE 802.1H settles
this with its Selective Translation Table, which lists AARP (0x80F3) and
IPX (0x8137): an Ethernet II frame of those types is sent behind the
bridge-tunnel header (00-00-F8) instead, so an RFC 1042 header with one
of those types means an 802.3 frame, to be delivered with its LLC/SNAP
header unchanged. AppleTalk Phase 2 (EtherTalk) sends AARP exactly this
way.

The slow path follows that rule: ieee80211_get_8023_tunnel_proto()
keeps the header for these two types. The fast-rx path doesn't. It
strips the RFC 1042 header from every frame and delivers an Ethernet II
frame, AARP and IPX included. Its comment takes such a frame to be an
Ethernet II frame from a sender that should have used the bridge-tunnel
header, and sees little point in discarding it, but under 802.1H it is
an 802.3 frame with LLC/SNAP.

So the same frame from the same station comes out in two different
forms depending on the path it takes. Linux's AppleTalk stack only
receives AARP behind its SNAP header (register_snap_client()), as Phase
2 specifies, so a wired node behind the AP drops the replies of a
wireless one and keeps asking for its address.

Which path a frame takes depends on the driver, and can change during an
association. mt76, for one, sets RX_FLAG_DUP_VALIDATED, which fast-rx
requires, only on unicast QoS data frames of a TID with an RX BlockAck
session, whether or not the frame came in an A-MPDU. Drivers with RX
decap offload avoid the bug while their hardware translates the header,
as long as the hardware keeps the header for these types (the mt7996
does), but with decap offload off mac80211 translates every frame.

Reproduced on an mt7622 AP running OpenWrt 24.10.5, unchanged: with a
monitor interface up on the radio when the AP interface came up, which
turns decap offload off there, and an RX BlockAck session on TID 0, the
station's AARP reached the bridge as Ethernet II, while its DDP, behind
Apple's own OUI, stayed 802.3 with LLC/SNAP. A netatalk node on the
wired side ignored the station's AARP responses, so it could not reach
the station's new address. The same on an mt7996 AP (OpenWrt 25.12.6,
mac80211 from backports 6.18.55) with decap offload turned off by a
local change. With this patch, on both, the same frames reach the
bridge as 802.3 with LLC/SNAP, and the node answers.

Send AARP and IPX to the slow path, as is already done for TDLS and the
control port protocol.

Fixes: 49ddf8e6e234 ("mac80211: add fast-rx path")
Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
---

Hi Johannes !

Now the above is Claude prose :-) I got half lost in the jargon when
debugging this. Long story short, I've been fiddling with old macs for fun,
and among other things have been designing a little HW device that bridges
old school "LocalTalk" (the original appletalk on serial port) to wifi/ethe=
rtalk
using a Pi Pico.

Once in a blue moon, AARP packets stopped flowing to my netatalk server.
I eventually found out that they were incorrectly turned into Ethernet II
frames by the AP. It looks like a (different) issue occasionally causes thi=
s
filogic box to not use HW offload, thus exposing the underlying mac80211 bu=
g.

Now for the sake of people who like playing with old things and plugging
them into new things, it would be nice to have this fixed :-) I've validate=
d
the fix with my little box and two different routers (both using mt76 as th=
at's
all I have, but quite different chipsets, see claude blurb above).

If this goes in, I'll try to get it into OpenWrt next.

Cheers,
Ben.

 net/mac80211/rx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index f8cfd04..d6cb3d0 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5132,11 +5132,12 @@ static bool ieee80211_invoke_fast_rx(struct ieee802=
11_rx_data *rx,
 			return false;
=20
 		/* Don't handle these here since they require special code.
-		 * Accept AARP and IPX even though they should come with a
-		 * bridge-tunnel header - but if we get them this way then
-		 * there's little point in discarding them.
+		 * AARP and IPX behind an RFC 1042 header are 802.3 frames
+		 * with LLC/SNAP (IEEE 802.1H): the slow path keeps the header.
 		 */
 		if (unlikely(payload->proto =3D=3D cpu_to_be16(ETH_P_TDLS) ||
+			     payload->proto =3D=3D cpu_to_be16(ETH_P_AARP) ||
+			     payload->proto =3D=3D cpu_to_be16(ETH_P_IPX) ||
 			     payload->proto =3D=3D fast_rx->control_port_protocol))
 			return false;
 	}
--=20
2.56.1

