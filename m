Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632183;
	b=wYtd87kQQW4NQEjKwiDH1QYfVwvosEqgTyUR4tZWfznmujA8g7gUXHRM+uvbnppQLODa
	 r53ZZviADd68N527q9s2BJJr1uESKUl5RYDNDYlf/6jQONGWsbQsQBpJ6qy4bgJXLFzzl
	 46INBrBgaWsg6A6wl6iVUIc9kZuEN+l6xs0QxRUx2BqFMmFX1axcO5lhTGP3lnFqGFB1o
	 U0iSd6ttIxkD/079f44jMJz3sMVWVaet7+nnxJn1Ztb76I/WnzpzgUU095d5loArn8XpW
	 ZP3DNRAVB6j+POhXetvbHH9EskLE8Y+Upy/E8Vw08KGYJeAp/fnMDZ/sOSEbPbmwJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632183;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u5SZKbCQXbF9iW3nxMOrAMIQl0CkUDiEwWqkFmAQ5l8=;
	b=SJvfMCZVL/u3YPTe8fAyIHPB8j7zv8BV1PMue5ogzOevFoHeRC7/UzcsgeuskouV+sTj
	 SX/767Xw+OyjhsVbU9ZJmP+n0doje+8Y/YxasfeyX/XKg1tnomB4KVrfOw+1mjWiRxlPN
	 k9JzxpJqMfNujE0tvlLByR0r/49jqysnDsbekz/drN7abU+D+iJDOJnQPeEo7QDqUc+Xe
	 pLWbyJjSBEpG0qCSPkzwSeHCrBIsR2zczlI6S1n66o0+ahWVyoU6M62grs7jQShi8fzlJ
	 u0NWr/Y9TtZrtqsoOdMSJoBhywxQU646XB3NVpPcBMq+YGVRbja/qUi4H0/F8TJ7x9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vtOTJMYQ;
	arc=none smtp.remote-ip=91.218.175.125
Received: from mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F22606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F22606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vtOTJMYQ
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=u5SZKbCQXbF9iW3nxMOrAMIQl0CkUDiEwWqkFmAQ5l8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797632180; v=1; x=1798236980;
 b=vtOTJMYQdeH2gCci0mW9GQrwX6b6LkjzyXG7eU6X4fQPES4DyFVYgqggoxabONXqf28tiYCl
 eDLX8FCKyTA7MgJUC3OJFN0QbpCN8cBWZnAuy2RjZKUActXLdxJ4AoZrtnC93wUuMc6pRtAfcbp
 6WFnTmKlOrG0trNZZfPJ8bQY=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2fb80b1e4397656b;
	Fri, 18 Dec 2026 22:16:20 +0000
X-Mizu-Trace-ID: 2fb80b1e4397656b
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 23:16:13 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Seimon Williams <seimon@mobot.uk.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_splice_C?=
 =?US-ASCII?Q?2H_events_queue_to_local_to_prevent_racing?=
In-Reply-To: <20261218-rtw88-c2h-race-v1-1-ca2ee9adf1f5@mobot.uk.com>
References: <20261218-rtw88-c2h-race-v1-1-ca2ee9adf1f5@mobot.uk.com>
Message-ID: <AC4F94ED-6A8F-468D-BA39-AF278FA4E279@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Seimon,

On December 18, 2026 4:06:11 PM GMT+01:00, Seimon Williams
<seimon@mobot.uk.com> wrote:

[...]

>Splice the queue to a local list under its lock, then walk that, as
>commit b47d748110fd ("wifi: rtw89: splice C2H events queue to local to
>prevent racing") does for rtw89.
>

This patch should have:

Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
Cc: stable@vger.kernel.org

as well. Ping-Ke would you mind adding them when applying, if you are ok
with the rest of the patch?

>Signed-off-by: Seimon Williams <seimon@mobot.uk.com>
>---

Other than that it looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
