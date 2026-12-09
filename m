Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810365;
	b=QKijF0B7D66toVxMNlwEZWBQA96te56lFpD3rx4mN7mHEV0W1lpMNiLsoV/F4udyVfuu
	 H4GkI+UIfCXaiKeOU5zsk2llZX2KcyOvffmm3MsSj4B5nokTMByR39xfiXw0on5wuoZHS
	 P5Um/tK2EkripQNylMNDMUZKe7TsyznuF2ANbOAm9hXo6oAue1DHF1PZpkp0b4vNPUlRH
	 8JrQaifVgyqIa3RrMFwj5/x8R2kegz42oj7Za3AsjDT8pgzkod8WMpafY8g15VrleKdzf
	 r00TvX+zCXw3LPRapR/TycuHuQynTn5XGOYfD/IhR6GWyrMAmA5qzdgT1r+5S+9wKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810365;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=cuy8IKU5l8cdOPN9QKEGfeKGfMNWlAQRAbrFH5QWAYAoeWtOQPGfE19SgSXzlQuCzZzC
	 dV3EZvMIM7Z7hyhoflt4Sdb7mqOLXgfzc4WTPWk0QCMmijFJZx+SGUVybwWoFr9LkIEhg
	 Vu//5M8SRXm5R9uQqbcFjGiqOdozfQEfRk22r4k7o6SporXIRppQq6IT8fxjeGtoXJey+
	 qWAP8j4lilWtjr3hnrayf1kAx8FZnxUi/4cQcjvZF3Jpup6QLNJ8Ma+Abqe8R2IHtu2XI
	 h5FZ7axYAklUHySOFub5vLwuMXeOBUVNIu2CbUOiZga1IiCN185jCHaJDISNaVEpgDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=b3lxfQJw;
	arc=none smtp.remote-ip=54.240.8.53
Received: from a8-53.smtp-out.amazonses.com (a8-53.smtp-out.amazonses.com [54.240.8.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9E4606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 09:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=b3lxfQJw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810364;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=b3lxfQJwL+phjQpeRPdQEvlhtLJE4CdANqWNUvCaaEZufbwXxnicZd3MEJifOMXI
	h9+BDi4fDk615cGB7Wd5imMwA0LKNrQdt3+1Rbl8C5GEvI9vYu+qba1aTmZz2X3Q8kY
	5PhJHeHmJcWGUtkMhlrXfsZ1O5Nmjy7vDyV3oj/Q=
From: Customer Billing <support@mslogicmx.net>
To: linux-wireless@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8B?=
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
Message-ID: <010001a25a3e5650-481310fe-5265-4ab6-a274-7e45f855a98a-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:59:24 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.53

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8C
