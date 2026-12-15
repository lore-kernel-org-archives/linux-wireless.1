Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348125;
	b=0kY7rS6mAY9FURdrkLN0FR0WADGRj8ccHk/10podmw0R3tFzvIDpOoMXi+8gNjdKv9U2
	 3ZUlYB9u0kMNbYzaWLVxh5Rc/39PAHQ1gSqCf5wNusubvhHleJT1uHSXLnkOtxnqmnYJD
	 6IURVet4+e6sO3TQ/Z4n6CZEhJoDVJrmNT29jw6JCZFf7AIMACAXJdYWMUzQh7uCSnb6M
	 2mTJPrXV5bKxLERFQ+MUgSzvA/JHOb4Z+4mJ/D1OoSdpRxtx4RHCZYuoaDQMpvgAOBQZD
	 +DmqIVqPVTHmE3d5BF9z7UsaKgYMEDLTFgr8kRqK6mbFgoufUMO8OuwYPf//YXd5iGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348125;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=wEFDGc3gK6XmAQv6BW4rI34jI42HGsoiBn0KrT77v0M=;
	b=Q+tGUtIDcMViVtD5atZHx+LtYDLF7xclO+5VRzujmehf7yyfm2QeKWiYtvN4VAFRemTj
	 TIaWD+Wjot/4lwPHbYpEl8NP+OQvbvuJdAvJc67h0dU0rublBICoIbUiOMnio/bdyuStB
	 FBeb735t8bH78Jw/b8vsmsCNouea63khF2e6mlg0yA43FtlpbqVYPwKkASv9jx2JlU6WE
	 Rj0Wi/PIEx69XcQQ/iKpCKwBPnyhYHt/8hB/0XmQBU+6m4DbEGpMWiS6Jd6LhPsUNBPKi
	 IScE51bAWjLjGDSyHJPBYOYrEYbYKqUi/4IUZy1kbcySSRF/iEig60MbWDIS97KMU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=aOJOQcRh;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7F0606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 15:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7F0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=aOJOQcRh
X-UUID: 4541b8acf89b11f1b9cf3d4034dccee2-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=wEFDGc3gK6XmAQv6BW4rI34jI42HGsoiBn0KrT77v0M=;
	b=aOJOQcRhK9e+m96Fpylwe8zy7dOv/QoTU9ba4rpS2NeoLMGZU80vYyGXnA9UMi8vX0RqJo1/m83+sD2q7zm47GGlKO9nynTgXk+JypUBGL9BcMUf6aqIVTSkNNstmhYr0Q8zX1mA6fHsMe8o1qFDZ0axTD/Rfgfz7X8WkHPYLB0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8fc46913-0ced-4dd0-8416-ef1109224cc9,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:36225cd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|136|160|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4541b8acf89b11f1b9cf3d4034dccee2-20261215
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <mtk31706@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 926722692; Tue, 15 Dec 2026 23:21:59 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 23:21:57 +0800
Received: from mediatek.com (10.233.130.16) by mtkmbs11n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 15 Dec 2026 23:21:57 +0800
Received: by mediatek.com (Postfix, from userid 10031706)
	id B4906200C5; Tue, 15 Dec 2026 23:21:57 +0800 (CST)
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>
CC: <Quan.Zhou@mediatek.com>, <Sean.Wang@mediatek.com>,
	<emery.hsin@mediatek.com>, <jb.tsai@mediatek.com>,
	<linux-mediatek@lists.infradead.org>, <linux-wireless@vger.kernel.org>,
	<lorenzo@kernel.org>
Subject: Re: [PATCH 00/28] wifi: mt76: mt7925: add MLO hybrid and EMLSR support
Date: Tue, 15 Dec 2026 23:21:52 +0800
Message-ID: <20261215152157.648826-1-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <f069fceb-a57a-467a-8ebf-5c947c34a03c@nbd.name>
References: <f069fceb-a57a-467a-8ebf-5c947c34a03c@nbd.name>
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
Content-Type: text/plain
X-MTK: N

Hi Felix,

On 25.11.26 12:04, Felix Fietkau wrote:
> There are a few issues in the series that needs to be resolved:

Thanks for the review, and sorry for the late reply. The series makes
significant changes, and reviewing them took some time. All of the
comments are addressed in v2, which I have just sent.

v2 is rebased onto mt76 commit 0519add28b3a ("wifi: mt76: mt7921: add
pci restore for hibernate") and now has 22 patches: of the v1 patches,
patch 2 is dropped, and patches 9+10, 20+21, 22+23+24 and 26+27 are
squashed. The patch numbers below are the ones of v1, with the v2 number
in brackets.

> 1. There are bisection issues in the series:
> - 9 and 10: patch 9 deactivates the DEV on disconnect, and only patch 10
> reactivates it. With patch 9 alone, a reconnect, scan or off-channel
> operation fails.

Squashed (v2 8/22), so the DEV is reactivated in the same patch that
deactivates it.

> - 14 to 19: adding a second link sends the firmware an incomplete MLD
> record. Patch 19 is the first to publish all links before any STA_REC.

Patch 14 (v2 12/22) now keeps the pending link parameter of commit
dd3f17ef69ed, and patch 19 (v2 17/22) removes it once all links are
published before any STA_REC, so every patch sends a complete MLD
record.

> - 18 to 23: links added through mac80211 never get the associated-state
> raise in firmware. Patch 18 also says the raise moves to the add-links
> caller, which is not true at that commit.

Patch 18 (v2 16/22) now raises the added links to the associated state
itself, and its commit message is fixed.

> - 22: adds a static function that nothing calls until patch 23.

Squashed into patch 23 (v2 20/22).

> 2. Other bugs:
> - 1: NULL dereference when a NAN peer is added, because a NAN vif has no
> channel. The Fixes: tag also names the wrong commit.

Fixed in v2 01/22: a NAN vif now takes its basic rates from the NAN PHY
setting. The tag now names 479146078a21 ("wifi: mt76: mt7925: fix
connect to 80211b mode fail in 2Ghz band").

> - 2: besides the leak fix, it skips the BSS removal for station
> sub-links. That leaves dev->mt76.wcid[] pointing at freed memory.

Dropped. Your commit d0c6b6533647 ("wifi: mt76: mt7925: free the vif
links when all links go") already fixes the leak.

> - 9: sets the band to AUTO on mt7927 too, which keeps a fixed band
> elsewhere.

Fixed in v2 08/22: mt7927 keeps its band.

> - 10: misses the WoWLAN net-detect path, which scans without
> reactivating the DEV.

Fixed in v2 08/22: the net-detect scan reactivates the DEV as well.

> - 13: a remain-on-channel takeover tells mac80211 that a ROC ended even
> for join and GO requests, which mac80211 never started.

Fixed in v2 11/22: a takeover reports the end to mac80211 only for a
remain-on-channel that mac80211 requested through
mt7925_remain_on_channel(), not for the join and GO requests of the
driver.

> - 14: the record's secondary link can be the primary link itself,
> whenever the primary has the higher BSS index.

Fixed in v2 12/22: the links are no longer sorted by BSS index. The
primary link goes first, and the secondary is the first of the other
links, so it can no longer be the primary link itself.

> - 15: the firmware link index from hweight16(old_links) can collide with
> the index of a link that stays.

Fixed in v2 13/22: a new link takes the lowest index that no remaining
link uses.

> - 19: on the error path of the primary re-add at authorization, the WTBL
> index is freed twice.

Fixed in v2 20/22: that error path leaves the index to
__mt76_sta_remove(), which frees it once.

> - 22: the key re-install skips the keyidx > 5 filter, so the BIGTK
> takes the single IGTK slot.

v2 20/22 now skips keyidx > 5 in the re-install. On the current tree
this cannot happen, though: mt7925_set_key() returns -EOPNOTSUPP for the
BIGTK, so mac80211 never marks it as uploaded and ieee80211_iter_keys()
skips it. The check stays in case the BIGTK is offloaded later.

> - 23:
>      - A TDLS peer's authorization reaches the link setup and crashes
> (NULL link_sta).

Fixed in v2 20/22: a TDLS peer gets no link setup, and the key
re-install skips the keys of a TDLS peer.

>      - A second authorization allocates every link again: leak, and a
> second teardown of the primary.

Fixed in v2 20/22: the links are set up only on the first authorization.

>      - If the AP removes a link that mac80211 had inactive, mac80211
> never tells the driver. The result is a leak, then a NULL dereference at
> the next disconnect.

First, some background on the MediaTek MLO design: the firmware, not the
driver, selects the active links. The driver therefore passes all the
valid links to the firmware once they are determined, and the firmware
decides which of them to use.

When an advertised TID-to-link mapping or an ML reconfiguration of the
AP MLD changes the links, mt7925_change_vif_links() and
mt7925_change_sta_links() neither remove a link nor switch the active
links. Instead, the driver is to notify the firmware through
BSS_CHANGED_MLD_TTLM and BSS_CHANGED_MLD_VALID_LINKS, and the firmware
then reports the link state to move off a removed link. This is not
implemented yet and is left to a later series.

Fixed for the teardown in v2 20/22: until then, a link removed by the AP
stays set up until the station is removed. The station removal resets
its band and sends its STA_REC removal without a link_sta, and
mt7925_change_vif_links() falls back to the vif conf when old[] has none
for it.

Since the links now stay until the station is removed and
mt7925_change_sta_links() becomes a no-op, patch 23 (v2 20/22) also
changes four of your recent commits:

- c3ce743bf8ab ("wifi: mt76: mt7925: install pairwise keys on station
  links added later"): its key helper is no longer used and is dropped.
  The links get their pairwise keys from the re-install at
  authorization: on MT76_STA_EVENT_AUTHORIZE, mt7925_mac_sta_event()
  calls mt7925_mac_set_links(), which sets up all the links and then
  installs the keys on them with ieee80211_iter_keys() and
  mt7925_set_links_key_iter().

- 03f88ac6ea48 ("wifi: mt76: mt7925: move the default link to a
  remaining link"): the move is no longer reached, as
  mt7925_change_sta_links() no longer removes any link. The active links
  now switch on the link state that the firmware reports, and all the
  links, whether removed by the AP or not, stay set up until the station
  is removed and are torn down together. The move is dropped together
  with seclink_id; the rest of that commit stays.

- 870e1e1b10c6 ("wifi: mt76: mt7925: keep the default link in the active
  links"): as mt7925_change_sta_links() no longer removes the default
  link, .can_activate_links() is dropped, so that mac80211 follows the
  firmware when it reports the primary link inactive. In that case, the
  firmware activates another link instead if needed. As for the uplink,
  the TXD of a data frame carries the wcid of the primary link, which
  the firmware maps to the MLD and sends on the currently active links.

- 361e79eeecd2 ("wifi: mt76: mt7925: keep the MLD record until the last
  link is removed"): STA_REC_MLD_OFF was sent only with the last link,
  for mt7925_change_sta_links() removing a single link of a station that
  keeps its other links. With this gating, the station teardown removes
  the BSS of the first link before STA_REC_MLD_OFF, and the firmware
  then skips the EMLSR teardown, so every following connection fails. As
  mt7925_change_sta_links() no longer removes links, STA_REC_MLD_OFF is
  sent with the STA_REC removal of every link again.

Please feel free to let me know if you see a problem with any of these.

Thanks,
Emery
