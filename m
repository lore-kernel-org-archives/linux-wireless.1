Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115704;
	b=YcT51pnXHj8DJnu+xVMbGPyvzGtSOo70qKOT7LnbKTP+VWRsVh2p5z5eUJMBDX1oKTEd
	 alQOiBMIQofOXLwBBViQCDFS3T+QMX5m/8NgpGSxm4GKLUOnZ2we7JkSmm3fh66t49nX/
	 uFUcjr8umXu3+e3GPFeXoLacn3+mTo3mRgJsURSDwoZlve7WuF9uCHvCmvcTvnHuvOvCr
	 ykOQ+71UrV5zvIC38AwuhFwwM2P6/hQiOkgyBpFyz7503x1hLAw8Lu2akpmonnWpmU3iE
	 BSpMy+D7mjq2p7ZmtSktFV/votbkOJTAIftnDlVJc+m0XRC0gg9ozIkZuqkH6qxiQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DMouR34FGqniipEP9xw9lJ8hVVh20BjE2/bQZjIU3y0=;
	b=xBgXQU7DrAfcEqHiWUu2ApeghuQy1xXLuiLrq9B6Hx7hGotPVh3EEKcT3NFtr5H3jJOu
	 aJonRwpyVix+Lkl4UqzK0DfS5lbbwK9rtHXmb6SFigGl0gZLLR+0aWHLX7r0lP+wr5tCI
	 r1l6buNqEvn0kN6b4GjqzGoQIscXZ3KiEwladAKW3deuPTnywZBagX24tAR6MYssCn4gm
	 sQp61I6dq2FauovDtvf5R4AwLqDhdIJ+H+alTyhZ87OL8YYkUh1NIs1E1+GjSsWVNsa+c
	 Ko1kG6VQcb/5raoxTZc8ZxgQT9MJGJhljowJ5hMwC77pX7uyiKMH7AGD8LVlXeFJDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ax+PosT0;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C2D606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ax+PosT0
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so18827596c88.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115703; x=1796720503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMouR34FGqniipEP9xw9lJ8hVVh20BjE2/bQZjIU3y0=;
        b=Ax+PosT0jCcP4xz/Mn+06wNweO5jhcE2pALWbC9+cQI4J/eVesGYcc75XadfWov9Kp
         TYo0vMyiZT5scgz2WaUnELTk5V5PinTIYw1tsDm88BFYx2hw1BaHpAwOe0kGjnmehy70
         s2jOqJq5cojQkWLAK0QWzdduroStpOZdIb7r1Qtu+E6W8v0kuiKSwZlUH/IksbfL9Hxl
         sg0PN8m4Jxjuw569mgNjwZMqKiTItNJFCRbCOox4pLxw8sTlBFFHNHUsIbATgWfRgrft
         pXFTwLI3NA3+SGrsPXeEgM4dXfB4DXc1N1Y5IMwQKPb0xYb/gAKkCteZB7Ro3ZpqoNTl
         NQKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115703; x=1796720503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMouR34FGqniipEP9xw9lJ8hVVh20BjE2/bQZjIU3y0=;
        b=aLK2vbuIw34GcnheeCgwKrlknwZEzAYze5+kJI7dNVEK3xpIJXqaM9afY/yuJRUVJn
         kfQ8oXj5g2LRrcqa0pLk7j3HMk7XBwKF0RkVrcgSfK2chdhlqXtr5egMlbOp3EI420Wd
         fNhsI7O6yHbZ3OlJuLaI93xMMDZgmExUOn6+c5yQuQGJnWAsYBXLeHFf9ugO5+HgJIcT
         /YpToJ99DwIQZQE+bpGWRkaNyNz9OFRhEDLlZVY/j4lPiy8lfRBbCN5DUawSMBbdLORY
         5g5U+/blrGVXDG+Bk/B/Nx3m0uHZYI0iLXmKha59oUgwn9W/qwBp/NvctqSJ5KLPSg3Q
         8O0A==
X-Gm-Message-State: APuU4Z+NA45rqykeHTLJoEtR/hP1gazGAkva4PEWQmq8QWw8ROPwHBuH
	T7bp3NopURllkBsE8Id5vOizXwJ12Qlt1tTS+akvx1jAv6vRdp3mXh6d
X-Gm-Gg: AZFdTZdbUdgx85yy8RNQ+0LTBWUh/VJpdj1S1uIp/I0NCxmdxPOK/ivr6DNdUdbWKXp
	tJvQLBKwKB1If9Y4Xe5vHHqKT47COOcVig93ETrrDFsh4hJcIJaeeD+Hf9mheyblE6oCRqBFG2G
	hgeWVls7R2fwirsmPPV7ZfZ0ekNRuY2bOl8pvqwn5DcBJcRlNN8nSvOrQdzRkHO17EqcwqFV3Jo
	zIh739Esmu/9w75KXoK6+ICc2//XFp0HYGmIRT8YReCsHNrx4nGOqcAyWN/+Q4wicHmQcY8l22W
	WRexvesJ/rcCmnAge2YVcCHehZP0g1DM9og7U3udtWXnTani0bh3ywKZ5YyE5Bxsj9P2AAcw6mv
	XO1Tv5/vAFOJoqTYpAj3nWloIQC3T4AhqEN6W9kjyrjioDqUsFAzxvlna5SzURluX9y0YpbRVsJ
	rtREB4TxqgkyBJDGVZ1NlLhgHFWPnT8en17Q7c3c88LEApQXKTiKlxVLtcBBC3Sl9+MnmcS+Zye
	GEb/fK/WfVlptFnaCCtGfe1YCvrM/PAZn0xRQhHK/5I+tTu2hdf9DeFVuS5QPQ9MOqyvhTGYk80
	VEreruu6Aonp9g9WB814eIdI9m0AZu37aMoK4tmccDSrhUl2k+td7NRqVYyZoVJHcw4pH14IE+4
	=
X-Received: by 2002:a05:7022:b90a:b0:199:4f68:7710 with SMTP id a92af1059eb24-1b5567b347cmr38719584c88.2.1796115703106;
        Tue, 01 Dec 2026 01:01:43 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm73973147eec.9.2026.12.01.01.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:01:42 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next 0/4] wifi: rtw89: check lengths and indices reported by the chip
Date: Tue,  1 Dec 2026 17:01:34 +0800
Message-Id: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

These patches add checks for two lengths and two indices that the chip
reports. The patches are independent.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on rtw-next.

I used an LLM to help write the harnesses and these patches.

Maoyi Xie (4):
  wifi: rtw89: pci: reject oversized RX packets
  wifi: rtw89: pci: validate hardware index of BD ring
  wifi: rtw89: phy: check LPS report C2H event length
  wifi: rtw89: phy: check cur_idx of TAS power report

 drivers/net/wireless/realtek/rtw89/pci.c | 18 ++++++++++++++++++
 drivers/net/wireless/realtek/rtw89/phy.c |  6 ++++++
 2 files changed, 24 insertions(+)

-- 
2.34.1

