Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303154;
	b=YJjQN3zI19dLv53XMBemonB+qbv/gcQaXic3RTa87qUasm8iJbyTmzSPd2NNZi6GMEzn
	 NCxQK6NGQUSPhIqtPD1QZdmbKZLNLpmAghtiybGw+in4ljeuhtZb0ZML8Hggx0ztntpyw
	 9OOsVuEHw2zUz7xzHpykWAWLOiHl3ruYFOul9ugFYDTna42v5NaTc77kNeLboCJVwO3NM
	 /km97sbomjTPuBnM3UtsT7LRfT45smDNh1jS0MkBL3uizlQvcbz+lD5rTnV4nxqz1l62C
	 u6P00iaQpHJE5uTFw8OexHW7ADicVXhA5q5YmaPRFrpU3BwN53v4eK2dPExbJ36O5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303154;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=78Oy5IltoiryFd6Y4x8C+IQ7aywsfqsgk9bNw7rsa30=;
	b=ylkkzZjInuqeLG7h0x/uNyneV/SHcewVGGsKFo9zvGPNoOuD9DICmG6rukVrdOmXhVgH
	 H6QFalnhgIxuESpCv1xFF8CD5dqwg5qzg3vtvM0XR+F31NzYjNwxhHQh7jEAGqn+Cv8dj
	 rrGUw1lT2rup0g6LBOSCFxZ2k+SBfRc8ZQhEVF7ZHI75eoI/6244jeun7I2Yxb3QoyiZ5
	 oV1VAMgt8zx7u2uT3P//8ITBXGqNWMKfrnmGTBvKRDmXJsIAgX2Od1G+9uS3cuB7FGmje
	 RuCMVdy/aCL6pZvUSeAm0ERtPh/TFTasTl6fHKHftzGh3OMh5pZqT7bpB2MUGun9A/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seagle.sh;
	spf=pass smtp.mailfrom=em1395785.seagle.sh;
	dkim=pass header.d=seagle.sh header.i=@seagle.sh header.a=rsa-sha256 header.s=s1395785 header.b="Ful/4sAO";
	arc=none smtp.remote-ip=158.120.85.235
Received: from e3i491.smtp2go.com (e3i491.smtp2go.com [158.120.85.235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D21C606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 16:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D21C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=seagle.sh
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1395785.seagle.sh
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seagle.sh header.i=@seagle.sh header.a=rsa-sha256 header.s=s1395785 header.b=Ful/4sAO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seagle.sh;
 i=@seagle.sh; q=dns/txt; s=s1395785; t=1798303146; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=78Oy5IltoiryFd6Y4x8C+IQ7aywsfqsgk9bNw7rsa30=;
 b=Ful/4sAOwiUk/Y9Ux5MoPpudBs/RNqdFePETUXFJAyMRNdSDP/nS88SFA14tSuzf9sNAA
 GJ/NeSHGxafbXy/Q3HEn1q+fhmihnDuU3GQkyXbJi2/Jw0sgE0A0BRzvuHo/T7mPrjDDktE
 3LUPUYF2Lr3Pc3ADf3+yrsrDKtg/VdOl0n93pSCG6F84zjdUVYyun3wRw2PSexAj1nHrbr/
 TmzLZx0nwWwUKgyXLD2kiD48OHbAhXWbtWrPrN3OLBuUOGltykvar2dTxFj7LKTv5qUIg4E
 2+RrSmJM3H7ixoy2cUILNRaZcI/wnsSgAVewXk+AUCEHFHURcB/rSf9L3fIw==
Received: from [10.195.252.175] (helo=jmap.seagle.sh)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_SECP384R1__RSA_PSS_RSAE_SHA512__AES_256_GCM:256:SECP384R1)
	(Exim 4.100.3)
	(envelope-from <marc@seagle.sh>)
	id 1xhUnP-FnQW0hQ0lFz-AuSQ
	for linux-wireless@vger.kernel.org;
	Sat, 26 Dec 2026 16:39:03 +0000
From: <marc@seagle.sh>
To: <8847444@proton.me>
Cc: <ath11k@lists.infradead.org>, <jjohnson@kernel.org>,
 <linux-wireless@vger.kernel.org>
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails to start (-110) with
 linux-firmware 20261224
Message-ID: <my4n94fg.4a2d8c5e-9d2c-4544-ab3b-13b317964966@seagle.sh>
Date: Sat, 26 Dec 2026 16:38:51 +0000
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
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1395785m:1395785arSYWOr:1395785sb3gs2wph9
X-smtpcorp-track: 6tn9sws5hIeX.hIijDu91o3mh.ydTw8goR3Sz

Hi,

Same problem on a ThinkPad Z13 Gen 1 (21D2CTO1WW, BIOS 1.81), also with
a QCNFA765 (17cb:1103, subsystem 17aa:9309), kernel 7.3.10-6-omarchy.

With linux-firmware-atheros 20261224 it failed on 3 of 3 boots, one of
them after a full power-off. Going back to 20261124 (3.6510.41) fixed it
on the same kernel.

Original report:
https://lore.kernel.org/all/5dB86jzHVaQqwIvjc09ZUpVcHfGi-VhnA3-BG9aVipSRjds=
4HXSgKpXZmQFj2cgkay70XfH8QHRcna6HSrtUjPfMCdjYQjlp-m46RGIP5VA=3D@proton.me/

I'm happy to test a fixed firmware. (Drafted with AI help.)

Regards,
Marc
