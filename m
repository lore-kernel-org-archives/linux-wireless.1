Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798917181;
	b=KQ8IYc+QuPXoTvXXd8iUDZIfxZHjF1D5OurJNgFZB9MusYbzSEZfqXojXgKaeLWJq7uO
	 518rHBFhPvYUhVTPuyMntH1xFkYVrsmuYQTliWxTDoouFNtM4+SVEmDcluppFRMmAyKp7
	 cUz7Pe2swoWIS0422dVQszsAEMqeEuCLWK8NHXPGvO9NObmgLi2AHHLE8xrwKpMX4wpYy
	 ZGRAlXd/3UZGCYdtFlhDHx/DlyA3bNHQ2K5FfBDIKwobj+Qh5QK/uZ9tlaHgEOyUKdjsA
	 OvyQd67ThfGPD2Ul+cCMtY3sMIJwJN3hd8eNA7D28mip0qr5zAs5S58TqoZ7L+7Hyuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917181;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ubJs1ydBLqYcPeIGr2t7vZpZaHcZq1moOs9P5vlOOBE=;
	b=LGNscaD3YIfyAukpEEd17efpb6vpX88hxs9ppU+zh9eO66O/TZzw3DhuF91tlYBThzy1
	 jGQijNpqyp4ngJ0/TX9YzjB8E+i4d7TughiVNDCklwf5FlGSMRubgQAMNu3iQYTdRngd4
	 n1d7E4KqV73OkOfW60aZAvExjWp0YL8ZXmw7CVSC7aTWJ3stcRUptabRsg3UhAbaenQlJ
	 GoUrLAcuU+pmb7Oe8EC8VoB5f8dO99gvO2zKkeeJN6V1lJG7Xx5u77t8NW/O31Dhnf2Ul
	 ccsXOhfcFYQmrpcmE993Z+30EK07HOPbn5kC87pglj6QOSMjCwcZRh8KeoMeuwX2clQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRCC34Mo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691AB606A31F;
	Sat,  2 Jan 2027 19:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRCC34Mo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798917181;
	b=lt7F6djK9VITvRs35c0wwTytMUyhoiRLTzKHOZd6yjFUoppRgtGZfgj0zjsaODr9IQTY
	 LjZqQTwjAbWnDcc5KYwBFLs24mmUzN8aNB25y+FmmzwQ8htqLZf2Ey0+7R9nqqzMivHpp
	 jQ5m2978RHJvLAa8cBY+yH3rgtmZ8jE5xpI+fuwRmYn8VindZT+oe/klOlY0ryalipPp7
	 kLy7UIGi7a8P0JBb6u2isnH/2C3C+DyjgWRiLKjGWYH1AnArys1/cp1XpziBe3HBXcWrx
	 DuTUyhCYls22kFamDYpR6RbyULa11uLDcxEiIH1jOkEmmEZ+oYzgxfcDK7pFDDptSxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798917181;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ubJs1ydBLqYcPeIGr2t7vZpZaHcZq1moOs9P5vlOOBE=;
	b=s7O5GkrT+9zrEe+QvBX/HINJ0yJ8dML0uSaFMR/tatygvAGB/+sTHKUTjKsj6sflQ8H8
	 RotgQacwxLFoWDy44cBofO1NDsENMY/K39Ner3InIMdhvzvy8+6Sj5LWPA98otZYQ4xa4
	 ZiJMmhtmLB0ZeoRROc5EmgNEAkJlR3g+4RPm69wTGhiscZk++Blxlco3cwRx2vdYmiA30
	 DgOwB1e/kdOpn051lppO0kXIR4HWwj3N7iQrDumimtg0dXpUwgRwJnjOTEkSCe7IsrNX+
	 DBQx+zr4RRx/7+MO333YIdxCAvwwN5tg+zZvlYN+qKHLG1shTwkWx9MIkg1BUSnUyqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 89B311F000C4;
	Sat,  2 Jan 2027 19:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798917181;
	bh=ubJs1ydBLqYcPeIGr2t7vZpZaHcZq1moOs9P5vlOOBE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MRCC34Moe1A60cfsnsI4BLojIC55XnlZ3bXJ1MbjEKg1y/zZQ0iCwwag4AiD4X+Ic
	 sYkgn/2YMPxZj5whl5+U+iJbr+Bsxf0bE38fNMGww2sdgyYUmjYKt5WHXkbM3z/jF8
	 xBzDOIg4MA++Z8AVed2X19eEFs5GdNW2aovGybVHI+X5tXhcpn8LpRwqM7YCJhYncA
	 mT+deCw0Xu5aP/iY54beH9nzBndokp7kc9GkAtf8gZD+rCtuY6uNWJddQxkhtkMwyO
	 Qyp+VZfV/UDgeeQmSWfzAuVEwlg4FCWmWtc4wlphTw/sS9KqKck8jltU3XX71gszaF
	 vmaaaMI6fc+hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0413596CD;
	Sat,  2 Jan 2027 19:12:59 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Subject: [PATCH wireless-next 0/4] wifi: brcmfmac: Fixes for error paths
 and msgbuf length checks
Date: Sat, 02 Jan 2027 14:12:57 -0500
Message-Id: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBAAv1L27EIaITV+RTwkcWtXbFp2oxZK/
 26sx2GYWUFJmBTOzQpCb1aecoX20EAaQr4T8q0yWGM70xqLUdLYjyEhiUyCcyiDYjw6750Pzp0
 S1HQW6nnZtxf4sNCTVDHTUuD61/qKD0rlt4Zt+wK2gxPAhwAAAA==
X-Change-ID: 20270102-brcmfmac-error-paths-b369969a668c
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, Matt Cabrices <mattcabrices@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798917179; l=2573;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=E4v2vCp432FRgis+cD4i4N9vzMRx+3+Oc09q3FexvH8=;
 b=bYFR0JXE2C0LDmAmDcEAq45J41/8K/CHpA0gCDtCZthL/FanFvN65jkcEnzRdvX2WQJ0+/GjW
 CMxOyEKIGEbBZA9yI2IdMaFAkSA/N/8yxnTPUU7mDt8qg3XQ+S++dQK
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com

Four independent fixes for brcmfmac, found while bringing up mainline
Linux on a Google Pixel 10 Pro XL (BCM4390, PCIe):

- The fallback to allmulti never worked, because the address count was
  zero by the time it was checked. I could reproduce this one: the
  firmware rejects a list of 30 addresses.
- A failure to create a flowring was reported with a value that the
  caller does not recognize as a failure.
- On a deferred probe, an error pointer was passed to kfree().
- Lengths and offsets from the firmware were used without checks. This is
  the largest one and can be dropped or split if you prefer.

Support for the BCM4390 is not in mainline yet, so the tests were done on
a 7.3-rc6 based tree with out-of-tree support for that chip. The patches
were compiled with W=1 on 7.4 with PCIe, SDIO and USB enabled.

I also ran private KUnit tests on 7.4 under QEMU, with a simulated chip,
for patches 2 to 4: 9 of 23 pass without the series and 23 of 23 with it.
On the phone, test code in the driver injected the same kinds of failures,
with the patches applied. The driver recovered each time, with no packets
lost afterwards.

The Aurora Silicon tree has its own, wider fix for the flowring return
value (https://github.com/aurora-silicon/linux/pull/6971). This patch was
written without knowing of it. I am happy to drop mine if that one is
going to be sent.

AI tools (Claude and Gemini) were used to find the bugs, and to write the
patches and the commit messages. I reviewed them and can answer questions
about them.

Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
Matt Cabrices (4):
      wifi: brcmfmac: Fix allmulti fallback when mcast_list fails
      wifi: brcmfmac: Return BRCMF_FLOWRING_INVALID_ID on flowring create failure
      wifi: brcmfmac: Avoid freeing ERR_PTR settings on deferred probe
      wifi: brcmfmac: Validate firmware lengths and offsets in msgbuf RX paths

 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |  7 ++--
 .../broadcom/brcm80211/brcmfmac/flowring.c         |  4 +--
 .../wireless/broadcom/brcm80211/brcmfmac/msgbuf.c  | 38 +++++++++++++++-------
 .../wireless/broadcom/brcm80211/brcmfmac/pcie.c    |  8 ++---
 .../wireless/broadcom/brcm80211/brcmfmac/sdio.c    |  3 +-
 .../net/wireless/broadcom/brcm80211/brcmfmac/usb.c |  8 ++---
 6 files changed, 40 insertions(+), 28 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270102-brcmfmac-error-paths-b369969a668c

Best regards,
--  
Matt Cabrices <mattcabrices@gmail.com>


