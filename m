Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423516;
	b=IKHv4BO8dnPj6uwux395wTuz2YcAHcQHS/+mRmTwNriihQ2avFMv1TE6hkjgXuGNZW90
	 xoVpkWisDrAsBx8WlH8BpxaQIFpHHm8yBVUNLwpt8cqpGEbVyQS1SWAyrbhkFP8sdI96Z
	 UlVlXEKK/2WLNDpCHJbdZ4bTo9TO8voYgAu7WpZeEwJDNIPB05zuZhX+DRKH/NfffKfD4
	 4iEqDU8eSmGw0cWFtwT/acJe5CCfjzq7RZ+Dt3avjB6OTBcmBf7NNjThO8D3AMrz71KlK
	 ayiyDn8XeLUhYgQzMsP7R2iNSINYweOyN6e/RJXQ8K5O/M2gEecTfNdKR/U8hkJdjLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423516;
	h=DKIM-Signature:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G5XDQqCBp9f9iVJzxzAglSE8ZNnmpeqSsjNdg9Au1fQ=;
	b=YcwLJSbcC3Oz87/HfBq/9nAVgkB/Ota0nIhHOh5euMvTYJiBSf171f4Q3840Nhz5Vre9
	 HJHJ7fefP7xZ7P9H8pYK82Ey5mi/NEizmEbfRxil/WFCohpGc1oIRjoEFVRJqcntsY+6d
	 VJvGC+n2iVatL/dxMvyohkDKtoBn+HdKCr8BrXGZ28HRwy2MgS606s7H8cjhllPOVZBW1
	 3afA9crA2gsWiBLKV9V37mgwdU4vgpfj2OMexm9Be/u3pcDa6pOkwEVVU6190DjRevQ8P
	 Lh+gGxTi+Rfpg9K9U9l3vEqXfAJf2bN1N5s3BU9tp9FGZqVlBKvpqRgUxYlofL1lkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ZMRG2Y1D;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4CF606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ZMRG2Y1D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:To:From:Content-Type:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=G5XDQqCBp9f9iVJzxzAglSE8ZNnmpeqSsjNdg9Au1fQ=; t=1797423515; x=1798633115; 
	b=ZMRG2Y1D5BLTrDGrsU/t3TGpqh96uillEmNNvE+RM+5LpZd5O9zUr6PMDAtTO+BmWY6RFgvq+Qi
	0mUf3j92Bjy+1FwSOmnJSgIDUNq+O3GdgKwOvpMbLH7/BZdzR73/QSAmrKF1zXfwSsvYThZkGM2lx
	rJUy+1ESmuyNAtJnvXKz2Or3hqXO+WQFeq9Hl/gxDNelAaUon1Q8zSiNnmOHAHulIgBvPO85wZiXl
	aSEtJZGW4W0NKiJzFR3f35ae7XxGfl01Z4bgbhRhozVp3IsQPVq1TPMne8o33hldeiyUKRO45WwX3
	6jAekd913q1QH4NKVVn3SP/M0DfXP/WLkvqA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnxp-00000002gob-0tZY
	for linux-wireless@vger.kernel.org;
	Wed, 16 Dec 2026 13:18:33 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Subject: [PATCH v3 00/30] wifi: mac80211: unify frame queueing
Date: Wed, 16 Dec 2026 13:13:22 +0100
Message-ID: <20261216121828.123460-32-johannes@sipsolutions.net>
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

v1: https://lore.kernel.org/linux-wireless/20261102203831.1058362-32-johannes@sipsolutions.net/#r

v2: (didn't build)
  - addressed some of Toke's feedback
  - also, but I failed to mention:
    - dropped mt76 more-data change
    - new patch to fix context analysis

v3:
  - fix mt7625 build

johannes


