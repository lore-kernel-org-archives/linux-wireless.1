Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797779346;
	b=5ePLQFrz+YaAgxbNWg9+9HMGwOJtFbLIzsycAwp1uva+ZnOBdWGQGB0X0BWtba436e9n
	 zH3M6OlOg3UhWJ5TuIdugkBzHrrOIjG/iG3toGSpp2XXlpvb8BjNkckVORjIxN7Ybefyr
	 jek8nUi2JQIyYxX8icg/Uxa0vwAl/oxxCM/tusQxuxIVearaavXebiea+NL6/n3mpi9QD
	 O7OY56DqugLXlBcA3Hr/ggDKl1zgFm+6KjLefkhC9qQj5LjhViqK/GRBBZTqQBXYViYxJ
	 ndopWz3vqY3bmN6WlVc1p1MTOibkl1DJYD1jW4Q7bxjJTHzDzrFxklqX5lTeBENBvXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/205SWMHlTGd8RiHodG92BciTesYZn6S40oJK/LSOIM=;
	b=G/2Zp3In/1uo/tQxrYE5GBWIp8oRB4lIo2pIP4HrvgJd+dPUrvLCVfGa2bKtOTOl+BBN
	 7Y02xFMzS1SopH3bZiTZha2v2J6RNp90NxQ6CeS60sFBEWKbvRwNYPw6yhyUq/eUBO4Hi
	 A4YR9tCgof59+ccnA2t1K+H5bpoTB1o8qmVdN9gIjcx0AIjg9gMJGQ+1qd2n2kDXaX2a1
	 llGt8ZI6ahyh3tb3PLocour46NC7SgXEjkMkQf0LPd4IycQ//lpL+qMjxmks+VXf4g9Rw
	 BKd7oxFfIMr73QDsBAmACb8yvNLmKUxWCT9Lk644bsPJUIRDKJNtqlzs+CIHa0WSiNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMfpR7La;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84203606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 15:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84203606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMfpR7La
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a36679832cso375206241.3
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 07:09:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797779345; cv=none;
        d=google.com; s=arc-20260327;
        b=VcUMWkaCw/ydP6hZbEGNfMDFcQbmfi3Ik+EEzLEWrmoqTIYU4RQoX8TkNUnKCbQLFl
         Br5R7sZvaju3n9uq9ELdbg8H4if7kG0FC5EyALGJYIEwZlpFMMlmVXoSlfk9QS/dQ+lY
         jjuh7VFMbdClwBtHHbLxvNPpipZILbjmh6kCwQQ71X+oosQ+1u34ebveNgLYv367H9Et
         t9TndYYCExTPxP9SDATygl9d3yQbZaI5aS1xag+ehrVnthhECpEp+QI9VRJl3E0gPVnS
         W7gEQlj5174gBPj8eNaZ0MB63O20Yd2446m92vL+k1QNTZ+hHeKG4um74DKRaKsY8Hi6
         ENOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=/205SWMHlTGd8RiHodG92BciTesYZn6S40oJK/LSOIM=;
        fh=eNAjNyIKVz20qcf2WHdXZfbhDs440NVBCh25mlHNBJs=;
        b=fx2JiGLWfV33fk90uVTSmie6nE1rQMDwAj+DBZ9GVd04qyRpiH5EkRTAbIG53OeL80
         0h4cGq7Ug6oRt6wB2H+1UFlg0DnnoWbW92+5P+h7bTeBDq2QjK5pZWcOvvMfjfof8oU3
         WWlZ6WH6KvxAnHeXsAVSrAMQPhY3EgxUoiCY7Mxr4SWUdcYa+gmTMLTjTjyJuGGu2PSA
         ToskerCEGp0578ozEz9OD+MDwlrZDnNY/RFoLjXXLJdtAOWAm/7weRq+X36G+US2w1yL
         vNwZe5PQZegALjjk7F+rQvyfq0blK6LfQCjpvayqz9Ey0D8tIkLBLoNfD/Q2bns4FOcL
         e9Xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797779345; x=1798384145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/205SWMHlTGd8RiHodG92BciTesYZn6S40oJK/LSOIM=;
        b=MMfpR7LaNheESsmy8rqMizj4lX7mhM4F6W4+/GUfIRXmFyWj6ZkHuQ0wVqc/9fEEwr
         geKxjyD4nEFE1/JGGWTaHiz7NRqMB5kmxqJmsvRbLLE1CjRWPqQTUis8RjJfvpOPnBoi
         IbN6boEcqSAa5hL/pUe/DTTJKAoCc8Qzrxw3ILb/y5OFpQfbfY+VGTkaZrGgFO3vmtw3
         Tp6KcM2wpwbw5cSQrR3CqEVKXW8qNwQyf0EG9J3kY/Z4scAwp9LUQTUGWuswV/9iJY7Z
         aEum56izWJtleaXsQNrFGOrZ0oJe8c1eObaDuZYm8/X7pQWPh8/tC5NcNFZWKBlLjHKK
         W6Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779345; x=1798384145;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/205SWMHlTGd8RiHodG92BciTesYZn6S40oJK/LSOIM=;
        b=ysdlMz24itRK3GXFnydSdSkhPXk+BZL2aBO3c57AYBlJVovoTjgGexXmyIrvttGXQQ
         ZafhdcdQGw8/8VTwuya2GRH3NnMjNtDtklXPdYIgA0H6OYXauYN46x4JEcbeTBQ5ERaS
         vLOuE/P7OZ2nD03XVd/ZTHCN9mH/3LObBDx13LyfBEY9nygnr8nwShyRBcS3yLamvMbu
         4P4sCFBWOUXfCdUIzq+kIr5Co04692UojB06OS5BFcaLQn3u7KFRwvQ3yvkpGIVCvMFF
         ijgRN7fvxtiO2VaEJQEiqwn1d3GMxb9E6zFgX9dahHEcxOwE4Thp5ep79kT3X7MNFh/E
         Zvmg==
X-Forwarded-Encrypted: i=1; AL+hErH321TTANx8XhGrbbKbnGbfwV3aYUBXcWChvfLvE/7bdpSAUJtHKryXLJP9p2wFBTGRjlyNwBMU40mpmgQQwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFabG4Cj0UdK7+Cjl9PatwOJfXPQhLZ5+wXu2faGpua3zmRzRPI
	n7HYFBQjpnbloEbu6CyxYs79UpgZaamLFh0VZ8rIzeVgD8fRrnSg8rcSyK4aum+ezgaalwtyiKh
	QbIE6WR7a3A0ID8uga4YlWagtq2JieIk=
X-Gm-Gg: AZFdTZfPW+CTBrYjpGyktIyzgSPlBTesZ2t+vadCPclYJpEQoxvIYAx67BnxE5fVSnG
	5eXKdWvSurO1+hQ6NpMlbDfdYAFSfd5OYtQAcntExODGCv0dLAqPdZidYDRF9FTAJezixFAAGeJ
	ngdzEg3YCElOBxWWbWtqQ4Kjh8qTFtFF4MPv3Qgi6SoD1GClL1RYq9RRx0KlEJt8hvZ4/MFp62m
	yPuz7p3MdWu1BGTGvN4Xz1D/zVEJrf6hgwUG0tpugJJUWI+BL11VW1BgWnyIpv/vhJ7ZfqtYyZW
	/vAD12/oME7QIygpPyVos1dVqm+cLITWHswWod08Ul2AAN9ddlF6BV50zYJUz/exFV50hLNN35E
	Ke4u0vSfBuGqmegX+ltM8L1VxBe4evVQlVz2jnaks501gwwaUgzyjVuy9fg==
X-Received: by 2002:a05:6102:8658:20b0:7dd:7bc2:cffc with SMTP id
 ada2fe7eead31-7dd908a2dfamr851247137.7.1797779345224; Sun, 20 Dec 2026
 07:09:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 10:09:04 -0500
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?=C5=81ukasz_Budzynowski?= <lbudzynowski@gmail.com>
Date: Sun, 20 Dec 2026 10:09:04 -0500
X-Gm-Features: Aa3M54poS1037EAw_RiUiM4jsfMxLddKPGeuLqsl3StFmQfHN7_YcOQPHA7g-gQ
Message-ID: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
Subject: Re: ath10k: QCA6174 hw3.2 DMAR write fault on RX of 802.11k Beacon
 Request (fw WLAN.RM.4.4.1-00309)
To: herrwaldo@gmail.com
Cc: ath10k@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for documenting this issue.

We investigated similar Intel IOMMU DMA write faults affecting the
QCA6174 hw3.2 on Ubuntu 26.10, kernel 7.3.0-15 (firmware
WLAN.RM.4.4.1-00309-).

Our experiments identified a correlation between these faults and
protected outgoing HTT management frame transmission. We developed an
experimental workaround using isolated, bidirectionally mapped DMA
buffers.

Repeated reconnection tests and subsequent operation (over three hours
of current-boot filtered logs on the same laptop) showed no matching
DMAR faults, while WPA3, PMF and IOMMU protection remained enabled.
One peer-stats timeout was recorded at startup.

We have published the patch, diagnostic experiments, reproducible
build instructions, performance measurements and rollback procedures:
https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/tree/999e9d083819976=
c85dde390cfae199e08db1a88

Detailed evidence:
https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/blob/999e9d083819976=
c85dde390cfae199e08db1a88/evidence/followup-review.md

Independent CI confirmed successful compilation and on-disk rollback
in a container, not hardware. This is a local experimental workaround,
not a proposed production fix. We have not established that the
trigger or underlying cause is identical to either earlier report, nor
that DMA quiescence is guaranteed during reset failure.

This follow-up relates to both reports:
- James Prestwood, "DMA write/fault when 802.11w is enabled" (23 May
2025): https://www.mail-archive.com/ath10k@lists.infradead.org/msg17088.htm=
l
- Tom Janssens, "ath10k: QCA6174 hw3.2 DMAR write fault on RX of
802.11k Beacon Request (fw WLAN.RM.4.4.1-00309)" (22 September 2026):
https://lore-kernel.gnuweeb.org/linux-wireless/CAAsBusP02gPx6=3Di6rYqGr71xk=
UuCzpkG9ujE=3DDfuG2Y9qmPfXQ@mail.gmail.com/

Further hardware validation and maintainer feedback would be greatly
appreciated.

Best regards,
=C5=81ukasz Budzynowski & Athena (AI-assisted research)
