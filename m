Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704320;
	b=FUB6wGRsknhupdoBZYtrHiTPS8Kvpl/JWbtCszMHpP0I07dToYIxAqYTi47k8Yhn94Vm
	 cscZdoWW+05fkd381VokwnP3h9/gr4bEPcccBM44VJy6FCDq0DKUO7VDod4sCXAXQjL9d
	 4Dw7KrTkGxPlM/QnQtcDmdLIOP86gXSxlKusSxoFWf7DlrlqqbICshDMVFG4PAjMIq6ji
	 uTw7ULC83hDTfsR9ETA4EvY23/07nVGS85IzNL8CDplfUKd6dKUBYecmv37b9tqMHijoq
	 C8v+OHJhtEs3y4Yoxxtk8xo7Gm3wdgLo7DSGrn3+JvnOQVntHRyxzBN2CS7z2gMNSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704320;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=C+CX9lzrPD7XwaB+Mix3jUcsaI9tR7e5N6lUXLj8GKk=;
	b=Lmz5OPqtx6+fg5ivGFUWBStBtfPePTPKXArf7I7jCh7lEg8B7tuL15PYbf8lze4YPVoc
	 EGkHnEgLtsLf86iThGwaedqZQS45nwOXahUxNszgwxykyCX28dLwCMSWQphTdwsGU/JlH
	 XUiTgb86VHB/timedmx700z8ItE6qzFOJn3kE/w0vIQdbY3koKaWy9kyQVYpVuI4IkQEi
	 4cSUIMt2sDAHhxKrChd0NxXXnpULVJwy4YOf9If+8ir9qMESdmfTUyf4LGMsczltk3tvT
	 A+5sC4p2xLt0qK4eN+X8XooYBGArgP8f9h8XoI4sfmC3Ie/6vaF0wSIoetjCSVQxbKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KOjfjp67;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72285606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 08:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72285606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KOjfjp67
X-UUID: e3ba9d7604f011f2a7aecdb2598be72c-20261231
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=C+CX9lzrPD7XwaB+Mix3jUcsaI9tR7e5N6lUXLj8GKk=;
	b=KOjfjp67AOs82nUFUbu0EcZr1jfeRLA86rFEU3NFphiS9FPDzPmuPc7VQ4EU5WoU4sBXysNlJr5DoNjBxaqKh/KYr3u/V1Ajp+PRJVGDJ97HWeQ6jdZspB7AzUbyJQ04TFoxuePLruJrav8bFPsS2L9ziCVq5dggxIdNKgnSAzM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:abbdd383-4723-4941-b966-fbe37d958ddc,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:a97092ce-5c3a-4b6e-b4c6-f3e18562b7b1,B
	ulkID:nil,BulkQuantity:0,SF:81|82|83|102|160|836|865|888|898,TC:-5,Content
	:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e3ba9d7604f011f2a7aecdb2598be72c-20261231
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <meichia.chiu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 554456436; Thu, 31 Dec 2026 16:05:06 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 16:05:04 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 31 Dec 2026 16:05:04 +0800
From: MeiChia Chiu <MeiChia.Chiu@mediatek.com>
To: <devnull+achterin.gmail.com@kernel.org>
CC: <achterin@gmail.com>, <linux-mediatek@lists.infradead.org>,
	<linux-wireless@vger.kernel.org>, <lorenzo@kernel.org>, <nbd@nbd.name>,
	<petr.wozniak@gmail.com>, <ryder.lee@mediatek.com>, <sean.wang@mediatek.com>,
	<shayne.chen@mediatek.com>, <evelyn.tsai@mediatek.com>,
	<money.wang@mediatek.com>
Subject: Re: [PATCH mt76 0/3] wifi: mt76: fix the per-band LEDs of mt7996
Date: Thu, 31 Dec 2026 16:05:04 +0800
Message-ID: <20261231080504.1061191-1-MeiChia.Chiu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
References: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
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

On Mon, 28 Dec 2026 05:15:34 +0100, Christoph Krapp wrote:
> Since mt7996 uses a single wiphy for all bands, only the 2.4 GHz LED is
> registered, and it stays lit when 2.4 GHz is disabled while another band is
> up.

Hi Christoph,

Thank you for looking into this and for the detailed analysis and test
results in the cover letter. The issue you describe, where only the
2.4 GHz LED is registered and it stays lit after the band is stopped,
matches what we have seen on our side as well.

We are currently developing and validating a version for the per-band
LEDs of mt7996 internally. Once it has gone through our internal review,
we will post it to the list as soon as possible, and we would be happy
to have your review and testing on it then.

If you would like to try it before then, I can send you the patch
off-list in the meantime, so you can check whether it covers your use
case. Your feedback on it would be very welcome.

Thanks again for your work on this.

Best regards,
MeiChia
