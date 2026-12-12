Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063133;
	b=daIJeL8ZbgELy8+iTs7jpws+ASAmyNkJqyNtYDN+wVedTqPktrpcz0D0QkVzdE+6j/1b
	 WVQEgsi80q+McoPp3Ce3BtUw9EPyDjj8Q0WGsSRnNk3z+oq4U1HZ82d8BtKxImGZHJNbV
	 A7NEKtqWPpL54nt9H4imprOLHPFxsC9dfJkq6suqWKFAHmdpC1wtRczVDGWpcKkYjM0HS
	 u5JiLvFHhnryz31+W2PIjCL5k7WiJoONlZLM4XTSAI82FJfjeWKCjolRi1vVrov0zv6y9
	 T+j+oIXXbIarUYNAF6ynRuAnp9WfHIcKKOKZhIya1kaziOc4njV5NpXxICBMCN6/L6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063133;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=dvw3yuIvHsSicKh7QL0OEktzEiH+XHU0Zvw/okaKIWo=;
	b=yA5rp7RfMHN3i66uSZIO73x3NHnGX6UWeu/HAA5vXGd2dRCD5kR/jY8PaqwbsgshGQux
	 WI0RGXXQGJXJdSZda1w/8PfdAj7IYAdbfsVuU+KedvWpyXagP2OCIaMq2K7cIi6tFOwPY
	 qcSiCohlEIWOn7WrHRRH+E9bff7cvCIUw83Iji+BNVSrvKt+c/LxRPIQBTqUWy8YFrH61
	 fSPiw3ymwgfnO0EVc6bSl2QPqqZx8ogVD5xFQfW7ziBAzClxOXt2e6b6CJfvACcr/wWgw
	 Mh2X4h+ysuSqLYg3iqE9oU5/J2NHTUIyMF62WsAldpXDPDh/ZvPefhzzKBG73Fiwc7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=guwolf.com;
	spf=pass smtp.mailfrom=guwolf.com;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E30606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 08:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=guwolf.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=guwolf.com
X-QQ-mid: zesmtpip4t1797063061t6fbb2f23
X-QQ-Originating-IP: yzm9gsSa4dpkIi+edE77OigHuJK1V/6ehU9FjPpZYtY=
Received: from [127.0.1.1] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 16:11:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6096605258484389108
From: Hao Tan <guwolf@guwolf.com>
To: Ping-Ke Shih <pkshih@realtek.com>, =?utf-8?b?546L6Ie057+U?= <marka8542@gmail.com>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [Bug Report] RTL8851BE 5GHz Wi-Fi disconnects when Bluetooth headset is connected on SteamOS
Date: Sat, 12 Dec 2026 16:10:59 +0800
Message-ID: <E88592EC47A4BBEA+179706305972.673876.929146568099523666@guwolf.com>
In-Reply-To: <dc970e7e30f34fc9bf891221be4664f6@realtek.com>
References: <CAFnn3oO=TfR=-SmFO4StsdMOfKA05w4yvogcfkbxh+OiuqAo5A@mail.gmail.com> <dc970e7e30f34fc9bf891221be4664f6@realtek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:guwolf.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OE2SNMSfMbmOn6OcMYC5MM4e+GHRJqSCf53KOFkRRlShfK2S5ioSXhYg
	Lp6lhRqWXpDkIpye/ECDXpYRTW4lFGRTnwdSA+jV9aVZHyMp35tI2FGBEhrhpE70XxJ4bxk
	lZfFZbbrT60zet4VgO7LsZV9nR8xIjsMrFieqU/iyKFxerwSy2ZhyxonlYZbEANFm7z79b7
	inaWN559plFIj37nZ3U6kbhdj1mZNbJ8gKg8r1s9gcrHY+K6RcsGt56Q8dgVfcIAwLQ1me9
	eXG9BZUVXj6SF1q2T9c1uumf1xdKT6ErjjyaWJ3NIlWCUoj3TI5pmf0wFwbAOu/bp/y4GLG
	FveIpPwaITswDr1qG0bLmKclnAhR1co+ReSlDVMoliCX0LVjUrORHui1nelj5RYwBBpm5pT
	30tsuh9qhbqRaoTQqXqSLjls7CqELgp53ptJw3QemK85BxfugdknNyxHxYupd1ANA/m7ads
	tVdbtc374dOoD502u6YSQQhpzQFwQBQTWcpSIocvA6WZ1ClOhB6WXqOSHJ8DcUaVERt6D2I
	iidMXBAsIhj63HBOnbs+zfTtvspyY9Ip2sI2dbVB7907Gx2dzl6kMSRoXMjEE/h7RzSwBRE
	9grZwd0Jg3OEdp8K9v9ToPFlWJzVSNpAryLjNKljxi6D0sWrIAWOc+oTIX1vGygW3vtvIce
	tv5i2rGMZa4pl5B/S0KzOKgc67Vez27C6GbjSr7T5+lKPNwwLSe8BpT0lLvvSmHR5HFBtmz
	4hJ8m223Va30dbr48WKXO9NWxVF6ypf+1Si5wGKD4sluA6tt5sUn4fIbIvIZaN3payfsECm
	uFpqB4RYUvd7JFwvkaX82d+PKWlafKf82hZHBgGhWRBc1TqFODurNc4ynfvk3HYh+yuh4AL
	ZsI7hOEBmPoRfCXmkxL7CrpgxEpW59xbJ6ZLzDIFoRuv6z6dhZLM52APhgx+aPVjwzmdps3
	r1hSvkWl/MDaJJeIdt5nzfxicXIT87tOZEecmXikCHs4iw3T3Y2Jz9r+vWs00LPV2EDH9bp
	IJjtCvd0H2DdDJKn8wzj+Z53wfAMY=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Hi,

> > Kernel: 7.2.7-valve2-2-neptune-72
>
> It looks like [1] can fix this.
>
> [1] https://lore.kernel.org/all/E6568F470624C07E+179429427543.116514.14355630958613033614@guwolf.com/

685dc94d51ca ("wifi: rtw89: coex: Disable pre-AGC for out-of-band
links") fixes a76501e1d148 ("wifi: rtw89: coex: Separate _ntfy_role_info
into two function"), which entered in v7.3-rc1, and uses dm->out_of_band
from the v7.3 coex rework.

In mainline v7.2, neither a76501e1d148 nor dm->out_of_band exists, and
_set_wl_preagc_ctrl() still checks link_mode == BTC_WLINK_5G directly.
On my RTL8851BE with the same rtw8851b_fw-1.bin 0.29.41.5, v7.2.11 did
not hit that regression.

So 685dc94d51ca only applies to 7.2.7-valve2-2-neptune-72 if SteamOS
backported the v7.3 rtw89 driver. If it runs the v7.2 rtw89 driver, the
patch will not apply and this is a different issue.

On the status questions: 685dc94d51ca is in mainline since v7.4-rc5, and
a 7.3.y backport was just sent to stable@vger.kernel.org. Backports to
the SteamOS kernel go through Valve, not upstream stable. I have not
tested SteamOS or this motherboard, so I cannot speak to board-specific
settings or SteamOS workarounds.

Hao Tan
