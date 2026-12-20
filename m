Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779475;
	b=g2rW1yk44Wf+ORbY+AKddbZRjjfZp4CI94/D7RafGta19TZv6fMRkF0W0lzsFLEp20xp
	 1kXzxaslFLfI6YSwWUpbdgfUsOXIdUT8d5ebiFy6AVsgWS4NUpzg5I5GUPnfIoqJap62V
	 1guR9WltRVF4uI0nVmboy4LvDyxffbI81nmliOVWQ0mGVud2OqKIc13bgbkMIYr5O7M7q
	 7crjG1rMbjxbyQITGpxYRkufRnvAWNcIFGZActQ4iSXzwliuKuIzL1nIKhtZO9YdT3m9S
	 EMgViwJ+X4FIex/Wg4sN6fqqGkaJ5Ik1/80dQDNQQG9nTakYsx66ZNfOak1NuKlC9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779475;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=qTGFCpo/Nk/n5fPfrszEa5Hf1ZDMhMoT1M2gQKAa4kg=;
	b=i6rEvBDFN1oZFlNJoBQU7018bZk591ifPNjKyQQM+m6V3nF7sMDrefnqdXJC/QBI1+F4
	 hBIghgtv80UxrP+Cu/kiP/mJBWyr/dHnEBuMsxiPgH98M1p7BQOUBrRVmY8yZsRm/PXs5
	 eUFHcEwISUFMwX1ae3ENDCydEancGC1HokzZscNu2fWSrsjEH9hQdqmCMoGo9DhSapT2z
	 jbl7Z251k/6B/ahvUjyT4LhEzIHZ3Kg9xEpZ+O7jIhCj1oalLy9ylHNFHa5a1IdELkAmy
	 wRFhZiKurovgUuk+zaN9Ef7dDbEukqaXY3ZcWGX12+seTBwC3+BizZAtLa9LqD2pALg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=N2ucWcvM;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A587606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 15:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A587606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=N2ucWcvM
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7203B1D87D9C;
	Sun, 20 Dec 2026 16:11:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797779472; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=qTGFCpo/Nk/n5fPfrszEa5Hf1ZDMhMoT1M2gQKAa4kg=;
	b=N2ucWcvMAWkdmWiNYm/palrKykE3uaAHZFOMKvUgzgV43oLmpegJHD/6tXHV9GLnZartsn
	c8s9TUWdV02ttm5cn0KzS/S7kmXFwhuv2RBTV8ZkEMf1pDlbksXBblHDi3vYJ+n1HeD4hV
	I3X909qt8tTL5jBUwmbB26arfkDRvydBoqqskP2XEvDbpgRvdaITZQ0cNV2y20smsJVAWY
	F8Fi/HrESRxSi483nx1T+PwvlFJ+ohi3yndjLq7kHEoG8D6Wrl/l5C+lyrcR2BU6qqkc/D
	FnhxaGNrBP4kBnfhKle/uBrUPWFCXPhuM4jmiQhpL0L1NdVMCMeXGV+qHFbx/A==
From: Michael Auer <mick@yoxcu.de>
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	Andrey Bondar <a.bondar@8devices.com>,
	Felix Kaechele <felix@kaechele.ca>,
	David Heidelberg <david@ixit.cz>,
	Shunsuke Nagashima <shunsuke@nagashi.ma>
Subject: Re: [PATCH ath-next v2 1/5] wifi: ath10k: complete key installation on WMI event
Date: Sun, 20 Dec 2026 16:11:00 +0100
Message-ID: <20261220151102.2542913-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215204826.32040-2-tomaspaukrt@email.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz> <20261215204826.32040-2-tomaspaukrt@email.cz>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Tomas,

You asked in v1 whether this also works on WCN3990. I tested v2 1/5 on
a OnePlus 6 (WCN3990, WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1), backported
to a 7.1-rc1 based kernel, in place of my patch. In 6 disconnect and
reconnect cycles every install key command (key removal at disconnect,
group and pairwise key at reconnect, 18 in total) got its
WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID within 2.5 ms. Disconnects took
about 0.3 s, without the 3 s timeout, and there was no "failed to
install key".

Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)

My "wifi: ath10k: wmi-tlv: complete key installation on the WMI event"
[1] fixes the same timeout for WMI-TLV only. Yours covers it, so Jeff,
please drop mine. My patch 2 in that series does not depend on it.

[1] https://lore.kernel.org/linux-wireless/20261210205251.1753951-2-mick@yoxcu.de/

Thanks,
Michael
