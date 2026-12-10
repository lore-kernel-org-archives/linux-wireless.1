Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893613;
	b=N39mnJQokgPXV56PV9sHCOHUX1O1dxa8W6iwdoUfcDAeBBpliEi6FDa1mTzde79HBTDr
	 ZhcHgtoL900TLcke/XLJSaGYbN+1vgW0HE3XEq10FP35mb2i1Vv/uSWe3Odi+D45NjECk
	 BiwxWTzB5lqEDlZwPLqY7Qm8KZwI/cdji+10afUZHEwvuZc+cbV0FB/pZiQ6HZ5zZQYYQ
	 sj4rpAIugjyMPBWmI0Zc8AY9FEaqHqsn4tdLzFx+XX5LHeuwIS/QJX+0Aja984TNUST/F
	 +ZL6Bg55OKnhG5WpAeOfNFqqtmfYViCf3fETcscWKYcFq+VQ3kMwe26YvD63SFxilbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893613;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=ucy0C5qAdLdxlaZynirjnlqn6urPFWI9ilBqnj34wxLA8X1X5LTJGh26ny+dg7qNuK+j
	 fxvlzHjUKsCDc8FB0y1XpvX/l0DD/JwCJb1CN7gcVbJEI5PgXsCkjzs835mb7FzisUhCx
	 boMSsC6QhgkpPwMKHAWDXIX+ikPVcTJXBYCITRVMF5TjfWpcMolr77Z+tn3uaKHHueJWq
	 UiZBZeBtgEAySWqsfyw/UeB5cLdnXNzB+iXm2Qn0eB1jDGL4YBw4msUkqqDxvgcjGW+Ec
	 yVXqvtvQbNyUPL1fHsC766PzoeRAFzENdnqYqB+fvQ3LwapyzwiCPpL2OCXRwVl/tqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=eXhm+gxZ;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=dLpGGV7j;
	arc=none smtp.remote-ip=23.251.234.4
Received: from e234-4.smtp-out.ap-northeast-1.amazonses.com (e234-4.smtp-out.ap-northeast-1.amazonses.com [23.251.234.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC7C606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 09:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=eXhm+gxZ;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=dLpGGV7j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893611;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=eXhm+gxZXUE8OBxlFE3gbImqis0Q1Tfmf0R9HI9e9hz5DV/kXURGQMWOOcpURZ6P
	XMskqe55qDgLmU3pJCHMlnHbtti/ko7AXR215TFPWNFEUUuDdS8IF8ZXnOqKqBIW3fV
	F7UY9+AmP5Ps6Zx6e5v4gqLlPFjS7O+2FhNgLu412VAESJ0qL+0s2/mM6PA0UuPC6F0
	R3yvcGNAQUZ2oqabHH3CJI8fS0tRVkskOH/nP+SjCzLTAMnAQhm6bHUQWlYjo5L24f+
	sMlw28TA8EL6es8WoONKFHY9j1gOTfCI4wDv4F09cyGGON8q1z+SL9XbBt77Uf9ht0X
	lt+X1GEb2w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893611;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=dLpGGV7j6ouhAzPvGHU8SlxwHfGrqQlBrL4M15cMzfWY+v66R4VBdgEzZQixwpv/
	a1s81xwA4mvCavhgzXW6F3FXEF3amWA2t6T6/jmnk2PjRZhX4jUlGD28R+ceeAERbTf
	LQfedgxyLMHNnEFGrvoHW3+aCsgCJ2HOsRUKudYo=
From: Customer Care <care@chinamailservice.com>
To: linux-wireless@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8D?=
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f3495ea-cef4e913-b8bb-4805-b87a-e6c0df315ec0-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:06:51 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.4

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8B
