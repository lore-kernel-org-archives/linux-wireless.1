Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345858;
	b=hGuKpvaXPYCmaFElfjhXom3ajW6kJNVnxOOlrqqQ+aNNTAB7+dCBuVLGyX9zoVZNzCQU
	 cTNY1eDqVuassbREknZ9VP6XaFvBSm5p3BdMIbejuvjHGnhUKssaAUpHq4QU4lG90xxGK
	 Kds3lplz7qmWEqMVUgdna5l5aZIOwgej+RwQIlOlYTqdvmiJzze/PP94BgN8kHtMZkpW3
	 l35sxoi59XdHYdDMJHX2QufP92XvYNDmmbWF6PfJPi0XIclMFKq1GVa1QiCDloFRbQ+cN
	 5USRuEe8WiyOPm1qFnCCdp+dDF5Et0Z1AtLRN5ush96Yh5oCVNAkhJs3XBzqLxjuhIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z4ocblm/5wV2m8VEcsuWZc9oraKO6qoY5IQxgRPkxVg=;
	b=rISzeAr1duJ15tJj5Iqf5FyggePQvKsliL8APw4ygFr838S4OSE5Ne90IcmIYevT4Ltj
	 iEZw19yXUHXlABT9Zgd2VC5A4pO1OY0fjRFz0Zp7aKq9gsFRo36ZicsXaY0EMwSQqX1l9
	 9g66Howbc+uKIUF+nO1/vixKUcgRoFhSNeqSQhtxmVks0fitZ6CGuvl7VDoQJfVYMrJok
	 ffZ6jS0LwIzs3kjfAufL/AVxFFyGhXwFN8wUvGV2PwbMBEM5wzAyZ/r8NZ1xP5etUt4DG
	 xkzaiOHnT95QC4PAPYwvx9bU+0ztnnN/UoVARcRlhjBb3oa0hP5ZuaBB/aV0zlI2JLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmHnrovZ;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3D7606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3D7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmHnrovZ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so900017a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345856; x=1797950656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z4ocblm/5wV2m8VEcsuWZc9oraKO6qoY5IQxgRPkxVg=;
        b=HmHnrovZE4iBdoaaoxQGE0TNOWSehSg0bJg8161vhGNQrBkuncFHTu+5ovakZ80/On
         X+cqI6FWx1/wAxLn/i5v9EupwdKEtKbByHd1aMPFsULDh4/ccNQFspKLX5kA6ZYsw/CK
         B3wAybgOABbbFuJ2frbod9zczUJFe5UumJlwAe3BlDATneovtc2XCaCj9STO8/zpWJ2S
         V0/tF9b+7E7YKr3N7mkTR+haCfkpHL14ByzoRrb8HhADKLaxHf5QN3A3AxvXt5TZLj2V
         FPOjQjHv3jkWNKNjtbHdsPaWQqOxXvPDLax1ralb2Yg4pKmFVgeHUh7Y/NsVTepf6ARY
         b3kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345856; x=1797950656;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4ocblm/5wV2m8VEcsuWZc9oraKO6qoY5IQxgRPkxVg=;
        b=2po/3fenIfhz5uQPiurCP1UfVuxSmDXqyI/F1DoY3hhE8DurRVonBgSKHsVl8nxmWb
         fpDm+ITwHLTbsYcnbZr96lR7YGF0p/qZgiHF7wHx+FnPu48Rf/7PHpzLr6EO8ZU9/V3+
         oCD3eK9dRQjpAVtg0XvptdLz+wouf6ustmTJKlm8Yl2zrd9IEifpwTKP0/rcizmwPdFj
         P7JQ5Np85nbMAWY7HkKZhNwL4bQEBpYsUuDCCMaNLEaYcOyUJ3cqqCg0P/9XjGZcqcCS
         7FRtGjd9qqcrSIohPtinsv6pukorbdreqgIf5vokS9ZQo8/N9lNiiHa4vwwmKucdxnV5
         axIA==
X-Gm-Message-State: AB4q+uEXIY9jEyX4j6p+CFmm56gCdzaqbEGE1IFG3LfJSORmVKJr7T9h
	odhAG0GThxxT7TqA3TQq4WHCPj9Xr2wpuPg08QGRasxnTanGxF6q8I1Gjc++yAfx
X-Gm-Gg: AZFdTZf/0LC+dSjDp3fL8YQzPrSHcPUHNfCJT/mBdYQFauZTWR1xQrf97qkQSHcVWl3
	IYDonRsC2jwONpwhxiEk6NcB1c09nVxcHOcjomVqCA1DjOpBoKIx2q0NParEt7JWdTlX8rllaut
	F4pVrjP4ILjD58iN8RBERhnuF/pMLPmJmtHND0cyNCOTeFg2SU3vdJa6sWnMyrOA1ws0oXsqAjU
	/LiwbVQR18/0UvNGPSI7NfQ8meOnnncGwxD50wjLHCoQGWGvKURjl42t4GLl1WmLkZOyoWd0HKv
	0vAhv0P0o5JLG/9eeAGxeFYUYDqisjCkr4v1iFhdOaMqSnhBsYpriM9G2baBI+k9l3XTYF4a7Mn
	4OQP1C+gVlx9NW6805b5qRc43d0MFCkRz/igmbxTdkq5mKPvqd+0lkBhHsqBjtHyH+Bn3DLtlUZ
	8yUr12JNIoHlDdttvg4SKMb/hQt2WouO/6W0Gt+EAnTCKmu8emEI3d9CUTRGrPyg0d/U7yvKiUS
	8n+7Xe1er0zotqECWTYbZ3mD94Gj0j3t6fWZhemzBeDy+oPObqmW4ITCWY7+kOjO6x/RBbzNVL8
	HHFnAi/Ey7SZBkR2XuXOy3QsHxbfRTML8Dx03q88NUr7ZqGlaNGcJWY=
X-Received: by 2002:a05:6402:1f09:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6c3c649a45cmr5972045a12.21.1797345855838;
        Tue, 15 Dec 2026 06:44:15 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm782772a12.28.2026.12.15.06.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:44:15 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 0/2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Tue, 15 Dec 2026 15:44:10 +0100
Message-ID: <20261215144412.31778-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When an access point stops, brcmfmac deletes none of its flowrings, and
on a BCM43684 the firmware no longer read the broadcast ring that the
next start of the AP inherited. Patch 2, unchanged since v2 [1],
deletes all the rings of an AP when it stops and on its link-down
event.

Arend pointed out that brcmf_cfg80211_stop_ap() and the link-down event
can then delete the same ring at the same time: both can find it open
before either marks it RING_CLOSING, and both submit a delete for it.
Patch 1 adds a lock for the ring table. The callers that delete rings
find an open ring and claim it under it in one step, and rings are
added and taken away under it, so only one caller deletes a ring, and
no ring is freed while those callers look at it.

The TX path still looks a ring up and queues to it without the lock, so
a delete response can free the ring in between, as it can today when a
station leaves; with patch 2 that also goes for the broadcast ring when
an AP stops. My tree holds the lock there as well, after a crash in
which the ring was gone between the two; I can send that as a separate
patch.

v3:
- patch 1 is new (Arend)
- patch 2: no changes, rebased on wireless-next
- "wifi: brcmfmac: msgbuf: count tx status only for the current
  flowring", which the notes of v2 pointed to, is in wireless-next now
  (ae13aa2ec885)

As for v2, the mainline driver does not run my BCM43684 (it needs the
BCA host interface, about 60 patches that are not upstream), so the
series is compile-tested only (W=1, x86_64). The tree I tested v2 in
has a lock for the ring table, but there too the check and the mark
were two steps; the notes of v2 did not make that clear. There I now
check and claim the ring in one step, as patch 1 does, and stopped and
started a BCM43684 access point while 2000 broadcasts a second went to
it, with test-only parameters to sleep 200 ms between finding a ring
open and deleting it, and to leave out the claim:
- without the claim, as before, both the link-down event and the stop
  went on to delete the broadcast ring at each of 4 stops (the log
  showed one delete response per stop)
- with it, the stop looked about 30 ms after the link-down event had
  claimed the ring, while that one slept, and found nothing to delete,
  at each of 8 stops
- without the sleep, the stop looked while the delete of the link-down
  event was still waiting for tx status, at each of 4 stops, so the two
  overlap without the sleep as well (the ring was full, and that delete
  waited for tx status until it timed out); by then the ring was marked
  RING_CLOSING, which the old check also skips
- after every stop no ring of the AP was left, and the firmware read
  the new broadcast ring after every start
The kernel was built without lockdep.

[1] https://lore.kernel.org/all/20261116124935.685189-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  wifi: brcmfmac: let only one caller delete a flowring
  wifi: brcmfmac: delete the flowrings of an AP that stops or goes down

 .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 15 +++-
 .../broadcom/brcm80211/brcmfmac/flowring.c    | 80 ++++++++++++++-----
 .../broadcom/brcm80211/brcmfmac/flowring.h    |  5 ++
 3 files changed, 81 insertions(+), 19 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

