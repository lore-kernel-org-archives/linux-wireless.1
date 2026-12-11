Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953793;
	b=0S97FXfU52pIf2uYalQKWyG/UmhSBivBNkdRVEGRQWhDcxeidgIOJq12wxnHq0HMt/e8
	 djxpC3aQynNdEkjWX4uves+BdwtV+E3PCQCdp3jrB3kgPsgYQ0+y3CPalafH0FYXYi2c1
	 t5qRckK7HrzO71BUZGKTPPSpW/6qCl1GBEErowMhKZmb0FTGpCE+V/AmTkwoiX3jU9DYN
	 6mwPGSFA/BXHwaxFRA6YBbyJq/76PSJbOjeIA3hmHe+hwqVoOevR2emJSXFFOcmLajwKp
	 NbZjhF3rFyUPC4NNimlonGQ4/VOrClDcv3FspzmoDF7sPV1Mj6RottDt0ZI3jklf5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NOYfLrpQIzKib1kElk0F690wisVros8DHU+zbCplj/Q=;
	b=Abk93h7ls+jABIpS//QalhuV4STBwmqZmoF8Jhdo9gniZQiCxmQhCJPZRu9XgoRteSs9
	 OIfKP3pTaZZZ50qUgAe2367SpaexXENGqpElSk6ew7qmXMZF9fV0p2QUUHFF5PE4/vd13
	 j3qZVQgu5mMhslwQf5l8Qnsco0xAqON76HGNKRBwefAxx7A+F0jvfSn5OtIzftEyA5WMf
	 OOICa2j/OfSLD9+dovVWz+YBXo+hwEhjA9HBcHc3xkCLcqCf4/a3Q+JhjUvdVJXig+Bt8
	 Md3O4wYLDHPQN3/7lv9q3S3bAJw12V/Go6V+RR/p0lzfzNUgsHyt56itf/+C73DRogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfNgUzdm;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8A9606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfNgUzdm
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso719178eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953793; x=1797558593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOYfLrpQIzKib1kElk0F690wisVros8DHU+zbCplj/Q=;
        b=EfNgUzdmHHXlGkMVgrBvLiJiKWEAB8Wbi6PN/DZdPAZTMxfZOpeWuiyXthOh0WaMyA
         Sngp+T7IHhm6k1bVyWCXOTRAy98o2u6nYEHB4ubXo24CBylti+8Ij9rmpqbFvOLjvLHi
         D67GjYfEGCQko9Ovut9r+6jDgvKPJmO/UuK89Jg4bUYLeuhiMdaxhQ4y4i1aBoQFve3G
         JGpDnWn1+F9fw6LV6EKH101yHNbiDxkDCEYfS0qby+xlqPNxfy8do6jX6W+ugUpgRMzy
         K6MycIv9zdrzGeMsTKuDLFa0TOYci4TKrL0PnvbWHJMvoI9/GsE86mroP0Pke4jrxw5P
         Griw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953793; x=1797558593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOYfLrpQIzKib1kElk0F690wisVros8DHU+zbCplj/Q=;
        b=T8er+LMBtDNWZ8HJj2u3LE0EASwAk4QEIB2xpvW6IQ7reWz4WwFLMUeR4suDg3FBpS
         b4BwTtzM85yeZjVm+YXwUR5XlFToYaE3DD8Mvpa8narip0eC13mMkF7B58b9XCQuCfGU
         ziwcU/7v9DzAJWV2lsyr10bSqpNMROgVomWmfVrmDCTnulqOghgtx2MjBcfPz+Kj8bKl
         TrwZkO0HvJ5uQXl+sDuk923vR4U3ReVxKBjLELMdYrJJKXVlSfIOfhRgbwba7vWe37da
         +HlAMbHdUyOIOmrBOgxVJboh547jk6hhu4/3AIHnGRHqdUWLpwVozWW1pq5XUYUgA12o
         iEUA==
X-Forwarded-Encrypted: i=1; AL+hErF+DcqvQze0+pdCSK5LMeast6cjgPTuiZzabi+yENPOTghZZST2yHr/5F0GJ/XhLzE+f6R2zkqYN0ikaW31TA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZUEv+3miHgVGy7IQCNQuQzslXGtFvvYZfNIaOhHlhKqkuBCmE
	Bccx6cISPR8J5mvfc/b0eCLobAF45nGy96ScptYsahu8FtwgOEZsuA40
X-Gm-Gg: AZFdTZeN0qhGAvB5snHXEuSJ6Tm/Sm5RNv2kGkNaGHafvff31hqx8P0hCj/gMKVjg1A
	947MUhkMPguDK/UjZFbnTZgudRtZx1tFy47OqyiaadvvdTV8exiJ4FxwZWytiPKXjSOHF9KR/7r
	3bNHBG/1XlkKL7CPBRWgK1NPaYhUnRLI1qOA7dFjUqVIsNEd4BQwuBVs64PdODKysvJ9xBa5DUo
	FgWbjjfs5JoyFmG0WDLbtJ7QR5U1bKzCYbIkfewPgrG6haDlVzILw6WBIndpFW3j+EXadYiHFzA
	ejoAA+R8xkwdpWocRKV6EnrNpZBugq2CTGU/beXFcuhdf6ncL6D2nUPjHY+Ojp69yQuk07TWHsi
	7qTB/igtEM2gWqTZGq6VCZj6L8QeoYFFbQYG6w2RMtoTFIZS0QhZkzNPDaiaOFZD+MHRwQXNSjI
	46KSEAn9uLgq+Ztm23B+Og0ysGn6uSj7occjsR54VUrik4rhVjJ3zdSEvVlN2hMionmX+vlhjan
	+t7vmRHERwI/0ng4+EF4C+GAXN0mHy92ISNVVLI2HdyWlJE+gP6ZqIde3pjLX5x//7HFyxHk43q
	Afnn0WlliwCwxRWocIOvtgmfAAV0twG2XV4w
X-Received: by 2002:a05:7300:7fa3:b0:389:cc60:a569 with SMTP id 5a478bee46e88-389e34e188dmr986404eec.3.1796953792535;
        Thu, 10 Dec 2026 17:49:52 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm808354eec.2.2026.12.10.17.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:52 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless 0/2] wifi: mt76: mt7996: fix HIF2 list locking and device refs
Date: Thu, 10 Dec 2026 17:49:45 -0800
Message-ID: <20261211014947.2958579-1-yyh94306@gmail.com>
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

This 2-patch series fixes two HIF2 lifetime bugs in mt7996 PCI:

1. Protect HIF2 index allocation and hif_list removal under
   hif_lock.
2. Save the referenced HIF2 struct device pointer under hif_lock and
   balance put_device() across all probe error paths and remove.

Yanghan Ye (2):
  wifi: mt76: mt7996: synchronize HIF2 index and list removal
  wifi: mt76: mt7996: balance HIF2 device refs on probe/remove

 .../wireless/mediatek/mt76/mt7996/mt7996.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7996/pci.c   | 36 +++++++++----------
 2 files changed, 19 insertions(+), 18 deletions(-)

-- 
2.43.0

