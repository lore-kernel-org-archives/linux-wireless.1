Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646817;
	b=p/qaKiTwIfvcLFRJR1qDe+InAje8EjXfXbM5tyyJfkwmWBxoFC5DFRzsKPsX6IgR5LgF
	 jvBQ6BkkRcPbUtKQfLVixLpHu/EKQtJj7IbdGgbkoQY5QcJMe2WOD+AXWD4LOow8AFUfz
	 9SLyMB2TMfpMESAatYUfEBXvzDzICs4A3PXSGopyuKS3mPQO9WSbJ0hT4b668TBegBh0W
	 EC/mpWX7OuIQJFtlTnk5CRwShNyiGzzzTBZ59mvzN/ZTHovBmbtislXJagKO2y97TJbKR
	 Eschhxc0H3/isS8mFfBiJWdCc1TcjyKvdKn9CWBz+P2QD6vjbC6/FAhk7n97DBJuM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646817;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=FXlUis8Uwh3z9vM81tChHWmulYX08aoNRzzIJtAXvC8=;
	b=oV3PQJEvrvbtjVyV1RpEzkvcnq06JVCJ2F1Op+eFXPpLNxls/+OfYDb32ijK7aNC4wcj
	 tn9srwRqCq4fYKrTkOZ+5v6RHWmpFdMZtWvzfldnuu/hkcjeLzEsS+ApzQA3v5T3iOBFO
	 IMmKxpQd/55SgIylXVl495TmZNRkwsv8eTWJFahj4tPUOe09U7Ai/23xPHxpB7mpByCdV
	 bMldMxfxKG1gRpGyWzxeEmnAa4taHkKxZR5Uekh/1ZLFyf2Ikx76O+c59FSleZ7QugEAf
	 U8cwvev21xgaPQch+y4fv34fJ0+ZdWKRv+wrn/7kfIfjJEsvxbvo0GUd4e42YRQRrUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C405606A683
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C405606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so3035631b6e.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 04:33:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXlUis8Uwh3z9vM81tChHWmulYX08aoNRzzIJtAXvC8=;
        b=xXybF9iR69zSF+1rVTySeW+8iDbl7r5OL5M36T+QXQQnvKiA5QHIYlNKr1B6SujyhD
         nS4fRA29dUwKU1PMeYl+wSkPo6JvNPUWQ0mQRd47i+2btJpDHLWpRzBaBwPs4cLb5ebN
         r4Zui3ir3q2xnTjVjnqxhACC01kRO4Xdm03VLcgu2drzVfF22sZ1YU5YFx8Pwgoz1VLC
         i8vc4EM7koydz+gi8ocw5DPt0jRdCrlIItGIiyj3pJEbGg+oi9XxgkNj127L6kLHb58w
         WvpuoJso1apyyvcC7QiTwYDkxiKpg+AL/mFEt+0hNzfcaZ26SjIPQCWDPaJqGd6Oj+JF
         31Mw==
X-Forwarded-Encrypted: i=1; AL+hErE6VjDUeLZ8mGO6RsQudFb4AcgT7QbK2gvwXrouCi9OPO2hAFZCah03DImKJwJ/Gm8ZiBGym7wNAGcKxUKjzw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/iba8sqIubjdMMvB/JgjwQwdyaVBTzlAOJzBhDSj7030z7KKnd
	rcEhEHU2wCf6GTeO9VdPrqr5v0VZ8mpCHLBaPxmMDNsJakrVT7nA/tc6G2dSLaM4ey3JIf5Ru4K
	bYgkOH3TzbtVZmtBjwLbhxImvmjLDHhuxdLKYvK5xN09WV96177e6mQp7vrM=
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1811:b0:567:c9d6:b2b2 with SMTP id
 5614622812f47-57f20806496mr8340507b6e.47.1796646816667; Mon, 07 Dec 2026
 04:33:36 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a7a0.fe9f304b.d2479.019f.GAE@google.com>
Subject: [syzbot] Monthly wireless report (Dec 2026)
From: syzbot <syzbot+list119b17d63ad77c24ff9b@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello wireless maintainers/developers,

This is a 31-day syzbot report for the wireless subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/wireless

During the period, 0 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 220 have already been fixed.
There are also 7 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 2528    Yes   INFO: task hung in reg_process_self_managed_hints
                  https://syzkaller.appspot.com/bug?extid=1f16507d9ec05f64210a
<2> 1392    Yes   INFO: task hung in crda_timeout_work (8)
                  https://syzkaller.appspot.com/bug?extid=d41f74db64598e0b5016
<3> 370     Yes   INFO: task hung in ath9k_hif_usb_firmware_cb (3)
                  https://syzkaller.appspot.com/bug?extid=e9b1ff41aa6a7ebf9640
<4> 49      Yes   BUG: workqueue lockup in reg_todo
                  https://syzkaller.appspot.com/bug?extid=b733a65a200ab7aa2cbe
<5> 25      Yes   INFO: task hung in cfg80211_event_work (4)
                  https://syzkaller.appspot.com/bug?extid=5506b2556159a1ab6923
<6> 120     Yes   INFO: task hung in reg_todo (4)
                  https://syzkaller.appspot.com/bug?extid=8f72a490f8e8879ee7e6

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
