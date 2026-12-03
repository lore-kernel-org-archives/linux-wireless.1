Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322365;
	b=klWlGOzJxla5S/OyOUcE83oHkAvXxrckLDSRY4/vCFBB3dYkk6t31t6/fixKj0f7abW8
	 kYjSTpB9dMX/gd1vlAgGFGrz7GQi0XQb2H/TKiJgVSnVHZdSS+aPbAEv6EBuODyeMAYqK
	 kHqJ525wBXcUfl4hwsF7tVvE5/I3R+sTcZXnNKGm4JKMQ5jFYbLeL0W0j8KOFxKdND/11
	 6+sb5wQs9NkID4JuqjXUOtrv9c8WFCHTd7aFQhm3lOMCnEm7e543gUdM6KN+fEBdXGOkV
	 ifHRUb46z67CUKsjLNPCDB4pdyc8H5XJ/hY4F+x60qssEgAaKtQwgFD9A7mcZ3318ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=luYY47IaAxiy9KgSLEE+bKDj3BYmQ74/1g16CAro0CM=;
	b=U2IShpRvDHN02V4yC0J0lxCVBY31gm6d4VA5t144soeuostkmE6UDCbhiiZA2HG1Brpx
	 0tRUa2cQ5NI0PNi6/uoNKyPpVScudQJxjgO3QnT40ftQvLYIMWqUm1O9YeqloK+e8iN9A
	 Uo6TPC72WJjagvbUx6ITIlJR2Ar1K0BmHlkoGE5KuqxmWyaVkAmIgwb8qCn34ZDC3PfPb
	 cYPp2xsyePFhbJkjbCaB5xuE/h/Rq+/Qpyo0FU6VWkn6hlwK8H5XtOv0X+1d+6XnRqL/i
	 76CqHjUB/DZ8rbCi9A7bkNlSgiGNID+SbrcpULAmSLHbKscf2W0x8gamfIGjFvY75YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6AvKZJ5;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18371606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 18:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18371606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6AvKZJ5
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id CA38B3FB6F
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 18:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796322355;
	bh=luYY47IaAxiy9KgSLEE+bKDj3BYmQ74/1g16CAro0CM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=Q6AvKZJ5kFyex3IR9ls83tWw5NLtOfI9ZSkPuVmHp9v9t4aecGWNKZ5XKnJy1bwBW
	 oST0UEbdQc+/ag8vNyP7ENbOGRwDGz99uqybn8dE0dFNoxDPJsGWceM2DSlv4/GTq3
	 MF1deSc6RnEZ/sQ2h3y/jd+OevHsCAWNw7Yhy6SSHDD49x3z/JC4LWsnS38qTkSP1x
	 miShINuS9OxNPbGIdsQx82Vh0hLVNOKdhODFqf+hB76BUYUErrI34khpV+e7L5WKeo
	 KP7zl1RbfGNgwPJjjnp5oZTyJw2mFGDp4KjEjxmlDc1Tdi5+3Lx6/YJCjE/IWqOErz
	 N/gntZPIWcUie4h3aWDHIXw8yqHddOvhCYhaXyvmxpq1FVxellkvTcugIeW7IF51kB
	 VmlJwn+bJAyJ+31xHcKwrxvheQZ4NxSGVw/VzUzZhoIW5Y/3gvJRAGMxsuLAkHW+Sa
	 MnPj6D05cK069KQoxs7SUXdU3uAKyUvLbgncgWhlmPj2RRs26Jz0MVJKGcb5rj61RZ
	 Ow5R10vilNlJnr2cxJJB4XJeqaHV+KmPQsdvpO/rRshxePcB5nDwWgZv8haAWJnEKG
	 7KHfP9bDqbI2x1bjgDu8qNckVyymYI4f/RCKOXBXnWWYSkthA+EX51bgVdchtTebHz
	 HhyqAhFRLTwaKteFWD7F6ta4=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-49953abe51fso498455e9.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 10:25:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322355; x=1796927155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luYY47IaAxiy9KgSLEE+bKDj3BYmQ74/1g16CAro0CM=;
        b=bf8ouN4JrgntOLy4VJ+a/eWqrG5Lt83DMuI4f+/DQVDHS8+a9gPfHaUlgGNE8Kqfe0
         s/c9PBharQAGfPy7xKQbunjVMZjJtcDYAO8vwfVO0a7FJZ7KWT9OuRiHXAjjYTyIBt0m
         CrUgg4QOHR91t6nFrHzmTrMhF1+DquzOpE2xXMazNNOjbcKpj8gAp4VlY0TU4UQv6Kih
         aJgDVjoANZA5jc1jMHx9ha02CRdUGMYMbOsRkw2oOPc1+t066ni0O287rJATuWzkLeES
         B6acpoTsLmAfqGTyotgGrKh2IZqpb1tRyAKWPEuSM22ZH0aiw4/Tp21BrE+8NKKQLAmK
         ViqA==
X-Forwarded-Encrypted: i=1; AL+hErFKGKfT265YDzqUkNebAJvwxe8Y4Nz4zTP1NBxdmDl1YnQRnwJG552ax20lm4AKDinoGiXPBNYnLgfTYm2Mvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9zgLCJm4rYy9GZrWbUQUxkKcuTT4XL29zATcvo9UjyZbYdZw7j
	uGDS8u6Qqvr9leuVVL2iaQ9I5Q7Lv4oRCi+sDnIqf0/kjawlWjAi4mfIdWyEW18jktW1iXo6oZd
	j8vVOJg9pOUU5rRtXYVVJIfmyPX86pquz3VJzkGB6QHX0PdTEYwh+polxjRi3MlMGQxt4weklI7
	cowsKDMnl2
X-Gm-Gg: AZFdTZdVhI4ra0vp910c1yyFzudkse0PPSSUovGvoaeGsUxjvGuK+Cn71IVN3ENXtB/
	AII/6RtphT0cdwSbdA6o6+gKsumnXMa/QSssq3KSY9m0cRtr4JCIZP2vZjVES6oJGHlsclMk63d
	aWStnw7o17kvdMy4YbXqOeUmP1aTzeWyjoT0m0Qqltg8cCVkdSgEeTADlH8he4zRup2AgO3qc8I
	75Blgm8tIfDMcoMTfwP6uHEKobzL/EQBYxOPuRvQCAY5FRak0W/zgMrZkMhLieroCyAcJHzuzcT
	SXvDzigDNrmid8P20yZYuo/2uaM8Nio5u2AtL3OaauCzGciUw8Lcfr6zVb/ZLLSO/d1pw7axlFu
	cSyCnVbMrIEhBZzu3OgG/q5Q2MjKV+1MibEBlO/4QraWu7LA/RH7tWTbmkviNuy4TUym3UkXrOA
	BXVb1x7SS7kffr7nb7j05bWxLRHBxf925berqivSnnZXifCkvfK4Xr6DBss3ZqzymfPA/HmXJCf
	T6saFQ=
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bb88922c6amr804669695e9.15.1796322355367;
        Thu, 03 Dec 2026 10:25:55 -0800 (PST)
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bb88922c6amr804669465e9.15.1796322354984;
        Thu, 03 Dec 2026 10:25:54 -0800 (PST)
Received: from t-14.home (2a01cb0008832300875c230b1888f250.ipv6.abo.wanadoo.fr. [2a01:cb00:883:2300:875c:230b:1888:f250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm83046005e9.15.2026.12.03.10.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:25:54 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	"Claude Opus5.5 (Frama-C)" <noreply@anthropic.com>
Subject: [PATCH ath-current] wifi: ath10k: fix out-of-bounds write in offloaded rx frame alignment
Date: Thu,  3 Dec 2026 19:25:40 +0100
Message-ID: <20261203182543.1103174-1-fabrice.derepas@canonical.com>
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

ath10k_htt_rx_h_rx_offload() validates that the offloaded MSDU fits the
skb tailroom with

	if (skb_tailroom(msdu) < __le16_to_cpu(rx->msdu_len))

then appends the payload with skb_put(msdu, msdu_len) and realigns it:

	offset = 4 - ((unsigned long)msdu->data & 3);	/* 1..4 */
	skb_put(msdu, offset);
	memmove(msdu->data + offset, msdu->data, msdu->len);
	skb_pull(msdu, offset);

The check accounts for neither the alignment skb_put() nor the memmove().
Two things go wrong, at adjacent values of msdu_len. Let R be the tailroom
left after the meta header is pulled; the RX buffers are 8-aligned at fill
and the meta header is 7 bytes, so in practice offset is 1.

- At msdu_len == R the payload skb_put() fills the buffer to the end, and
  the following skb_put(msdu, offset) advances the tail past it. skb_put()
  calls skb_over_panic() -> BUG() before anything is copied: a
  device-triggered kernel BUG (denial of service).

- At msdu_len == R - offset both puts fit, but msdu->len is now
  msdu_len + offset, so memmove(msdu->data + offset, msdu->data,
  msdu->len) writes offset bytes past the end of the buffer, onto the
  first byte(s) of the adjacent struct skb_shared_info. This is a real
  out-of-bounds write (CWE-787) of offset bytes (one byte in the geometry
  above). The byte written there is copied from the last byte of the
  DMA-mapped buffer, so its value is chip-controlled; the downstream
  effect of a corrupted skb_shared_info was not analysed.

The msdu_len originates from the chip's HTT offload meta header, not from
an over-the-air peer, and the host advertises rx_ring_bufsize =
HTT_RX_BUF_SIZE (2048) to the firmware, so an honest value leaves ample
margin; reaching either condition requires firmware that reports a value
larger than the advertised rx_ring_bufsize.

Compute offset before the length check, require msdu_len + offset bytes of
tailroom so an over-long frame is dropped instead of panicking, and move
only the msdu_len payload bytes (msdu->len - offset) so the memmove() stays
within the buffer. This closes both the BUG and the out-of-bounds write for
any offset, without relying on offset being 1.

The issue was identified by static analysis and by reading the driver at
v7.4-rc4. It was not triggered on real or emulated hardware; the fix was
compile-tested only (drivers/net/wireless/ath/ath10k/htt_rx.o builds clean
as a module on an x86_64 v7.4-rc4 config with CONFIG_ATH10K=m) and was not
runtime-tested.

Found with AWP (https://github.com/canonical/awp).

Fixes: c545070e404b ("ath10k: implement rx reorder support")
Assisted-by: Claude Opus5.5 (Frama-C) <noreply@anthropic.com>
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---
 drivers/net/wireless/ath/ath10k/htt_rx.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c b/drivers/net/wireless/ath/ath10k/htt_rx.c
index ab2d373b4..71d77ac09 100644
--- a/drivers/net/wireless/ath/ath10k/htt_rx.c
+++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
@@ -3226,7 +3226,12 @@ static void ath10k_htt_rx_h_rx_offload(struct ath10k *ar,
 		skb_put(msdu, sizeof(*rx));
 		skb_pull(msdu, sizeof(*rx));
 
-		if (skb_tailroom(msdu) < __le16_to_cpu(rx->msdu_len)) {
+		/* The realignment below moves the payload forward by offset
+		 * (1..4) bytes, so the length check must account for it too.
+		 */
+		offset = 4 - ((unsigned long)msdu->data & 3);
+
+		if (skb_tailroom(msdu) < __le16_to_cpu(rx->msdu_len) + offset) {
 			ath10k_warn(ar, "dropping frame: offloaded rx msdu is too long!\n");
 			dev_kfree_skb_any(msdu);
 			continue;
@@ -3237,11 +3242,12 @@ static void ath10k_htt_rx_h_rx_offload(struct ath10k *ar,
 		/* Offloaded rx header length isn't multiple of 2 nor 4 so the
 		 * actual payload is unaligned. Align the frame.  Otherwise
 		 * mac80211 complains.  This shouldn't reduce performance much
-		 * because these offloaded frames are rare.
+		 * because these offloaded frames are rare. Move only the
+		 * msdu_len payload bytes (msdu->len - offset), not the
+		 * just-added padding, so the memmove() stays within the buffer.
 		 */
-		offset = 4 - ((unsigned long)msdu->data & 3);
 		skb_put(msdu, offset);
-		memmove(msdu->data + offset, msdu->data, msdu->len);
+		memmove(msdu->data + offset, msdu->data, msdu->len - offset);
 		skb_pull(msdu, offset);
 
 		/* FIXME: The frame is NWifi. Re-construct QoS Control

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

