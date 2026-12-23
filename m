Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.79.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036897;
	b=GSfg5ADfJm5XCJ4He7HyEfvjoZM0w3s09lSfio3B2Qn+1D2IhJslxHFwGP6endzCZ9OJ
	 0iRfxI7bZNDuyRy9g5DortI17gbCd+2kk+GiAh7mDVaJPod9mss/KsF+juimj6JpbxiO9
	 z4n1aDP8bbtCkk7mTEATifqTf49bt56EUOpwaTqNyqlhNSy5422HoM7swQmeLLgwAN2ZN
	 fG4ZWWIZRORFgkdQVJKrkYBzA3a0wiRQRsJMszATNqj3Ke/J+dalxpdPXFd+eaW6+UVkM
	 cMD67u23yOelynvlm+K1g2hLViaSaDXFFdk2mOf7HCzsl8lbLnMjzww6oa1CJMizObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-Id:References:In-Reply-To:Mime-Version:X-Mailer:
	 Content-Type:Content-Transfer-Encoding;
	bh=aGUZUlIAhF5LGdiXsuJ8yypInAX0HE+Yt+LhoopykVc=;
	b=DpRTg4T99/LzAXV+OmPItc9bwauZFEa7Qa+ohWnw0YtARUADLhUq1oGUxLA744qk7gv4
	 eY5HxQP+vTZPgbrZ3rQoEfsxt0YCjNHlpcxrtPZOj8p01y7QcBscpYHTBCajdT0AUSjYS
	 54zsMgve2nG29/7M9Pf4rnU8g5ky9S/+C5+hEsnLasz18IRHMITeGUt5zZlRyb+UVyap8
	 7Z+pFFowuFrqZtG15gSBcc3O3WwJHYkbDWQX/Q4/r7YuQSDVwCVjI7F0IV0biah8EAYIa
	 OXlJ9EhG9MwqFXAs5UtwZFRik6+qRxaciqNLs/mXGl1XiDnQxdAu/iJaAfUHqLPz9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=goPIKdGS;
	arc=none smtp.remote-ip=77.75.79.23
Received: from mxc.seznam.cz (mxc.seznam.cz [77.75.79.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E20606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 14:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=goPIKdGS
Received: from email.seznam.cz
	by smtpc-mxc-76cf4df758-lb2qk
	(smtpc-mxc-76cf4df758-lb2qk [2a02:598:64:8a00::1000:990])
	id 67abe21e995f50b467256c06;
	Wed, 23 Dec 2026 15:40:42 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798036842; bh=aGUZUlIAhF5LGdiXsuJ8yypInAX0HE+Yt+LhoopykVc=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=goPIKdGShEXRW6xLneMSQUJG/JLByuxHqiCjUwPBEDfnXeDJbF/xoisBpH9J0k1zD
	 /kGugyOQlPm3AjKFWlgl2+q+ycc8vCp3mM77QcfYcuetbq57z/Ae6GRKk0saul7ofX
	 T4urkoPfPOeMWxC9pQXnU59Wt/r5DEUC9Vpledvh9QGnzxSJlWGJoZUZlMS5NTS/yr
	 C6NLOrrZpwdC0ni2z0RJJ5iJ+SVAQjdIE+E3TZczdgNHeXO6rrSELheNL11/RfxmB7
	 Gg23kgN7IVuA6iuBlhK12yJyTb6JwXbBslLhWe66GYuqt6bpMpQMqyndOWUen9/PWM
	 NRqNKoH7oYyXQ==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.48) with HTTP;
	Wed, 23 Dec 2026 15:40:41 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: <jjohnson@kernel.org>,
	<linux-wireless@vger.kernel.org>,
	<ath10k@lists.infradead.org>,
	<a.bondar@8devices.com>,
	<felix@kaechele.ca>,
	<david@ixit.cz>
Subject: =?utf-8?q?Re=3A_=5BPATCH_ath-next_v2_1/5=5D_wifi=3A_ath10k=3A_com?=
	=?utf-8?q?plete_key_installation_on_WMI_event?=
Date: Wed, 23 Dec 2026 15:40:41 +0100 (CET)
Message-Id: <Uj.Zsud.7cHwpKQIM7J.1hAzrf@seznam.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
	<20261215204826.32040-2-tomaspaukrt@email.cz>
	<CAFEp6-2bcpvcEBTO9u=jW8eN9OJRKfQM3fB05UDDzPPJDH-rjA@mail.gmail.com>
In-Reply-To: <CAFEp6-2bcpvcEBTO9u=jW8eN9OJRKfQM3fB05UDDzPPJDH-rjA@mail.gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (szn-mime-2.2.28)
X-Mailer: szn-email-ebox-5.1.48
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Loic,

> Is there any reason not to move the completion entirely to this event?=

> Or are we being cautious here because some firmware/hardware might not=

> generate it?

The HTT completion is still needed. The 10.x firmware branch, used by AP=

chips like QCA988X or QCA9984, does not have this event in ath10k, so
every key installation would time out there.

> Can make the naming a bit more clear like: has_wmi_key_complete.

Sure, I will rename it in v3.

> Add a short comment explaining that this preserves the legacy behavior=

> of completing the key installation here when the firmware does not
> support the dedicated completion event.

I will add it.

Regards,

Tomas

