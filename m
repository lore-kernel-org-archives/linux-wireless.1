Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971614;
	b=byiw31qrlP9pDDxsZIcMjWHhGzbh8uWbeqpqkMkLjnEz0S9ivjBRKbH4Kef6Ri0p7KFd
	 6ALtNw/mwzBcXaGHyEikI84v+Pm3CgWHpFIPU+PgbWAbkiTLRDO/3F/ko1b2VGaUw4uAL
	 4pDogsJDFJ2vpbz++JJDONBuGn3QP3YB9a3C2DAA8ilDwpTNLtE0OOf7TLwRGJ6aD+p/J
	 y/8/BMlVtnrbwz3ZBhrKFt09kk0VJMMI8XXZAQisy4SbiSYbbSwsErbHgMTq2hYXnXBGC
	 Ary0aP80Po6FzIvlABS6iLSj4SLN9GkFCPBFXMeplvDWDAtMccuTMU/pWKyp9rfX/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=;
	b=DupY4kwpQLcTZrzbhRTZp5jeXhxEQmYEo6q6Crsmq8DJHvKl66Vx6oOqwFLc3/X9LYyK
	 upSGt4WYEygQOzsTMSNyBgP7XvCBr3ziXKbEDi/FlYOMTzR0E1fdVjchDyhCg4BRfVGwT
	 Z1bGfr2vmpxS3CkL5te/Eib8DjaSKAnfzh6RbsjH8/YZ+GGO52x6hJUwslIEeLQlIIAAo
	 0eihj9EyIjEfG2fHUhQO2h0c8s4SuCvGH5oIgCr7/2IQZ6xcRmdTXCiuAwXBpwcDDI9G1
	 x0b/E8sH/gkTKYS0LUAXAGpKDzfjAjKLiynoknPQMIPrC00nX5tF9g4jyCe3+yspXkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aQZwvFac;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AA7606A337
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 20:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AA7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aQZwvFac
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so175951566b.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971611; x=1798576411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=;
        b=aQZwvFacixsfc1N6KSCWlrCrWPnOKiO1rSzDYKV0oDkna1ZoHuSxShXDP6fqcJ89zg
         1Nt9ka00CR0MNt9haH3RWqzmhAvKAgE/tKLKSjpVsAgyu+BPGqwqORbaLMosvtrwkvXE
         vp9fTBLaBo5TxjBrfnSRPaFJZc7vzYxy2H7XkdXGa1o7HnK5addg5p6zL0hOS2rRYCxM
         vNAHCPG76GaASE46oee/7egr2U2gIG0QIOeoi58QYIz2Hgj9NB0nKw/7tN4V+FsskV0k
         mTHJ3Lht4yi0YhsmQSweBq9l9Xdrxnj5tsPQX0U+dzETxu2+Z8hJz6w83kWt/9zfQAE7
         6JNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971611; x=1798576411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=;
        b=LuS1EFOAP1LPC30V/W80ZEy2WSqBphJmoaF0jbzRRquIIDAGR8nJvAV/hz3od6LULS
         nV5GwwjhrX2H0b6hrKLJXVwLkrS5ilKGLZu3ex6rpPKXMgSBrBMbCaEe1R+m3hafk2CU
         BN6JxVYo0TD5GZETESP832TYzIKeiyXuPuVBZ1EAkhDyrCOvOQ4V4WwvCgj0aBl6fB+7
         IlpcpdUqGvU+gMzfnawI2ta6pGFPhdwsd0HBTaKvYdrEuyJS0J20G/OtnoO3Jq8LIa48
         3tB1hjntvaqMNj0Npk+jYSE6lnUpQ2mxevrzByfB97RTo8AJZLMCacmJzZknKPEOAeFw
         Haig==
X-Gm-Message-State: AB4q+uHAQv7L+dzq9ziJS5VhKCXJdKCeeZrbKYQkrYcr8GatJMRcToSN
	ERhcrzAqBiOlLlkWEd+DnIEjf2BfAwB4V8S5S9dzlxlQQLdTlvNDQFW+vNAumhS9Mg==
X-Gm-Gg: AZFdTZchYPeAM5xwNEC8n6LIZ7FLP3184A9VBJJgl2F8lb/BmyDXkj5oiR6TYv5JQaM
	9/FzO7SJh0em5dXKI12+OjlDCz+8eWRCbXvqKYLYsYYPEHMkpGDAoQtUTk+0G+iBv7Ey+XFXu1D
	4Ed7/Ap5J3l37HLvJH52mRvosynBnMqzFYK9IfzkoQKdC2Bx35SWCy5IvEEIdtUwHUStYJyIKks
	utY4fzF++Y8UGjb8kg4+OLEuec7smC5BUvqT7CpceYcfMgkSIcXIIgLlMhL1ArwND/IuXDFyYhW
	hdnrtV9bAuxl+R1TyyMy5E2JBLoMii/uXSPw3GS98MmUhUOmp1t4FCIbq3LnEaW/3VcBRIkKjjz
	GwDRx1xwu0BZ6exd/M8FePTprrN3UGGaS90ecIf4NlZgxvWUfiOuaKDtsuNAqtcO/+1d6WG3oB2
	Qupy9rfUZVope8m2jtV/Wq2k96xKDuShbJj0KQoTEOulHSi3CKkHzy7jeNXUv0JoBRZj2U2iIM8
	0W0GQa5obYAqcufi4R2WwJ+bgDPa8OmB2+6qwezr/sWphplCAPnP83iVp+jhCLRg/Auv8O5PzNN
	9UujPtnEvyu8ES/ob9II4nKcZLsccGfUhlKWMPScBfthbVwXdUWzdpNHGQJ0rtGpI5qfLEpvJjp
	1f3/Lz8PpCeHsDWCEq7aY5ulbIJmRUpkob1q7CPwZoxIcSX7UlR/aF5kFGfpEzJPzcztZZliCib
	blqYKSKb8+m2+d6PPscrO1Qgc+iIxNdZNtpnzp2v0sbIDqhs5/O60D5loAK3o+aj666PkMN4onK
	3Yld7h1E8BHNT/JBE0HztipAxIhoTjbt0vy0yQtCUMXSmrGM1M+VV12jyjYRBVIL7v29X3fqrz7
	MFerAsgnicgQTcvPFpQSfI8ODD9wI+E=
X-Received: by 2002:a17:907:72d6:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c59ea5e3040mr248291966b.1.1797971611465;
        Tue, 22 Dec 2026 12:33:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 0/3] wifi: ath11k: select the hardware mode
Date: Tue, 22 Dec 2026 21:33:24 +0100
Message-ID: <20261222203328.2715260-1-julius@bairaktaris.de>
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

ath11k always takes the highest priority hardware mode the firmware
advertises. On the Zyxel NBG7815 (IPQ8074) that is DBS+SBS: three
radios, with the eight 5 GHz chains split between two radios and no
160 MHz. With the board data OpenWrt ships for it, the firmware also
advertises DBS, which gives one 5 GHz radio with all eight chains and
160 MHz, the layout Zyxel specifies for the board. ath11k has no way to
ask for it.

1/3 adds the range check on the firmware's mode IDs that ath12k has.
2/3 drops the regulatory events the firmware sends for phys outside the
selected mode; with DBS on the NBG7815 the event for phy 2 hit the
WARN_ON() in ath11k_reg_handle_chan_list() on every firmware start.
3/3 selects the mode from a table keyed by hardware revision and machine
compatible, with one entry for the NBG7815. The firmware advertises both
modes there and both run, so the list does not tell which one the board
is built for. default_dbs_hw_mode_index does not either: it is 0 there
and on an AX3600. Qualcomm's qcacld-3.0 uses it as a hardware mode ID,
and ID 0 is SINGLE, which neither firmware advertises.

Semih Baskan tested the table on an NBG7815 on OpenWrt's ath11k (Linux
6.18 with backports 7.2): two radios, the 5 GHz one with eight chains
and a 160 MHz AP. A KUnit test on ath-next that feeds
ath11k_wmi_tlv_hw_mode_caps() the NBG7815's modes (0x12) under its
machine compatible gets DBS with 3/3 and DBS+SBS without it; an
unlisted board with the same modes keeps DBS+SBS, and a board that
advertises only DBS keeps DBS.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- 3/3: replace the hw_mode module parameter with a table keyed by
  hardware revision and machine compatible (Jeff Johnson); the
  Tested-by of v1 is dropped with it
- 1/3, 2/3: code unchanged, rebased onto ath-next 6c17058df513; 2/3 says
  that the events come when the firmware starts
- v1: https://lore.kernel.org/all/20261027075544.19144-1-julius@bairaktaris.de/


Julius Bairaktaris (2):
  wifi: ath11k: skip unknown hardware modes
  wifi: ath11k: select the hardware mode by machine compatible

Semih Baskan (1):
  wifi: ath11k: ignore regulatory info of phys outside the hw mode

 drivers/net/wireless/ath/ath11k/core.c | 30 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h |  2 ++
 drivers/net/wireless/ath/ath11k/reg.c  | 14 +++++++++++-
 drivers/net/wireless/ath/ath11k/wmi.c  | 28 ++++++++++++++++++------
 4 files changed, 67 insertions(+), 7 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

