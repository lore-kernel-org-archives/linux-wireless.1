Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177854;
	b=2a3VYeRiZPBN08WxkVxevOD7/XVMW4Sj3sSftdxnnzjnc7CYKnAVtfbvMn7HFsn0sWFe
	 WImwtE3Qb/7xPbukMZhA4huts9tNXVlWXJJBLRacKl8XR5PLcRV2CtvY45bcr8+5vc5ms
	 G7BZ7eP2SR//65FOwd7cZJafNhprby4xtTvtf//jDJwdWVg5Yicecq7ymwyfRamSnJG3X
	 TmfRy9wdwnmb4Wt2AaIuXQGAozdbzumZQ/wfigymaaUMSUKsWMXop83zLKssUu/RcKRb4
	 zgPNEsvvlkpJ8BeGSE3uHpHSm8mXFOVDkGfTsdCZrTEVCxErEXlutu/LWT7QL2cvQqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177854;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=8dM6fFh5NyGWp4iNhldahH5Y2xeeYZJh4tH2w7xDniE=;
	b=O5cspyDV73tHiVFGH2M/V0/ayWubqYvYL1gfhSeAUwOq7u7831CnJ+BwzZ4cwiUPTrVW
	 waLyq9tOqMUK9tidiBg/8RGy7SXfU5gKuFpqo2urV/sgX6BTtThL1g+evOmQvQpH4BhQN
	 hrTdNXdT2FFwoe0jnjbRDS+t8Pjb4a6pgNpNh8FuKOHsvHfXaPpOmBPwiaU5bJSpH5zLi
	 YfrYo4Nc7tAq2XoIXPyWMQ1W/H2Q6Qp1d5677FjmWX5CEAg2qFeBIe/rKOkelmHmRxfL5
	 QJUK2aamhdGq+TghHfSM36JcKn2OKN4Z+epQk+/SSl96XW/yMv35THWLYCVKpmk6VLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QJcxMwmj;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C708E606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C708E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QJcxMwmj
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B22HN9W0589736, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796177843; bh=8dM6fFh5NyGWp4iNhldahH5Y2xeeYZJh4tH2w7xDniE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=QJcxMwmj1aQY6ZVNnD2Cx5iSoaGcKO1ylKNyevnY/vAUUctTgTDDI+GCI0lTMEMls
	 TRFhResnShFZVkHEpmfKFWGOSmbYF+ZZp8RxtqWKJ/8K2gvZbaP49ocDe3AZsPA2t1
	 QJIBI4BmmRt7NqO1sUAOi+7D2snzIbdq//euX/4j0fKnrKUQuYXRTLbS3LDbrrpSws
	 9uik18XsReLr+lsRwRgxJHhr4+QwqXsQDhovspAVOhsc2v1L7pE0Tt+nWaC23gmomq
	 LtHKBq1q8CEcq7q9tUmIQNUPZRPCKkFBWOCsQoQgfws3NutVBbhbA2RRCq7gYNKV2m
	 KPFm8GDNGn+7w==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B22HN9W0589736
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:17:23 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:17:23 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:17:23 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:17:23 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next v5 2/7] wifi: rtw88: skip the dynamic CSI rate
 without a cfg_csi_rate op
Thread-Topic: [PATCH rtw-next v5 2/7] wifi: rtw88: skip the dynamic CSI rate
 without a cfg_csi_rate op
Thread-Index: AQHdfplBLxeEuFYj2kGaAsZl+y2WsLdJCUCQ
Date: Wed, 2 Dec 2026 02:17:23 +0000
Message-ID: <c281f9fc4afc4963878dbbdb781986f8@realtek.com>
References: <20261127180034.1058591-1-hjf3108@gmail.com>
 <20261127180034.1058591-3-hjf3108@gmail.com>
In-Reply-To: <20261127180034.1058591-3-hjf3108@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Ho Jie Feng <hjf3108@gmail.com> wrote:
> rtw_dynamic_csi_rate() runs from the watchdog for each vif that is a
> SU or MU beamformee. new_csi_rate_idx is only written by the
> cfg_csi_rate chip op, so on a chip without that op such as 88xxa,
> an uninitialized value is compared with cur_csi_rpt_rate.
>=20
> Return early when the chip has no cfg_csi_rate op.
>=20
> Suggested-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

