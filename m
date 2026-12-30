Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634811;
	b=vbplWqXURFTZFYK8J7k23PnSNNKZ7JyJXHed2Xz88fy/ISKziM7AzsfWiYARY2nPvWNc
	 gRZ6J2Pvpkwg/Tl+0paYjrsOCI094NKbxHzZf2DNE10Q6t4dZpTHkq0602E06WouwA7ED
	 T/uyEHChGOF4+mkqqcCAwNV+CuFo+66v7Qb82dFjdmE38cLFCo+zSZaAywIWTliu8NeiM
	 LQvZCsr4sIAe+5Ub0LghM7ocALTqyjK6OT9nbACzj0D52zolrAUV6p6a5BWFnLUqfAn0x
	 g7Tb7h41+gCVN219Q484+9yUh4NEqy42zTs34pn9a4/r0Qu0yP4X25EsX0v8imkLBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634811;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=2JZKcy1f4b0UcPjwFcjivzg/GPYREkebQ8OPu2WevxU=;
	b=RVoitZYwS/N7++SRjMInbIQJ0wcp39/uNUvRLkBKqKq1KuZMHeQDGHqzlKAeiuKX1o2m
	 pulW+f5R/sud7282B+fKdYzk3seB7S5jqJzJDcf5+j6mOpvyg4XCH7WFL5D5Cl+6oco97
	 h1EUdBfMEz6rj0SUQz79pOQCV9Hfvz5XbpjOccoj7rWlA4um0X8NyMqydh65DGNhMHqaG
	 S6bhqPobVdYO+j2L6Vvzu03NHS657swDpiEy5zGOK5s59Tlo7kVmLAGwc9Fw3nvFKsHGG
	 jUEkPwjL+qf+epasSpJJfWCwm13d4pP152WTHrc7RLDJOwDEhRNq3FTpck8ODD/wZQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5754606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 12:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5754606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-866571134fdso7690020a34.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 04:46:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634809; x=1799239609;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JZKcy1f4b0UcPjwFcjivzg/GPYREkebQ8OPu2WevxU=;
        b=jDoMZxfRR/KPNXm5maqszezrawMWFjdCgAKREZA0SpiyntNV0392BFNQZkw/7veniZ
         baM0at4zl65hX77yrf1Eo+GgeEwpA5nhORjk7mwTsonlYXdYPOVRnS8wQBXs8LnkL46x
         DDmNU4rQrRCx6J5lGAePBKvKEapSkRsvVPfBe38B0+VV9qcmM1hhnuBeFRK6wBkanRUb
         tTQaJQA6G/2H22PrtmHD4fWEDuMGNbGo5LLD92UaBBERZmjwJ8tj6+/pivSk1SG2Kaf8
         +04TcTXcP8bkvrij/NQk1vae5dIyIALVBbDOMhjKF4h/NAC+pnLwDbyy1NcGdSRRNUIj
         UHNg==
X-Forwarded-Encrypted: i=1; AL+hErGKEfbqRob6ptxSUcZp2OrPNDll1SDrLidzhvwpwieNyJh0dmMrffGIXmNJ1A2mwUaRVJG8UQBxP21VpbzhEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcC1obUeosYKrND0K8TrSvXFSazNgaLrsEE1X8aHb2u2IN19XX
	uhHtQjiI+QCV7NjDQtt60BmHXG2wnQWWaMydrQcnHI3HF8zBlLylUfskmjPl5vR8O+wSGbZvDwP
	/BinUUwK6300FnBr9O2DNpEvrK91c9e6lY/e4iH9o/GyCUcqM9Nb8qG8l750=
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:bce:b0:587:a8d9:c7d4 with SMTP id
 5614622812f47-589a3ea4799mr18863002b6e.10.1798634809716; Wed, 30 Dec 2026
 04:46:49 -0800 (PST)
Date: Wed, 30 Dec 2026 04:46:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34fd39.c414113d.21e78.136a.GAE@google.com>
Subject: [syzbot] [wireless?] WARNING in ieee80211_rx_list (4)
From: syzbot <syzbot+22d310a5b84dfcb263ee@syzkaller.appspotmail.com>
To: johannes@sipsolutions.net, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, linville@tuxdriver.com, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel..=
.
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/li=
nux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=3D116dd8ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3De5f22949337dd19=
4
dashboard link: https://syzkaller.appspot.com/bug?extid=3D22d310a5b84dfcb26=
3ee
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D17faa511580000

The issue was bisected by AI to:

commit ea77f12f2cc0f31168f2e0259e65a22202ac4dc2
Author: Johannes Berg <johannes@sipsolutions.net>
Date:   Fri Aug 21 12:44:45 2009 +0000

    mac80211: remove tasklet enable/disable

reasoning:      https://syzkaller.appspot.com/ai_job?id=3Dd4d8e773-5dba-4cc=
f-b06e-d35f62378af4

AI-generated root cause summary:
The WARNING (!local->started) in ieee80211_rx_list() fires when a frame que=
ued
via ieee80211_rx_irqsafe() is processed later by the local->tasklet softirq
handler after drv_stop() has cleared local->started. Two defects allow this=
: (1)
ieee80211_stop_device() drains local->skb_queue before calling drv_stop(), =
and
drv_stop() only calls tasklet_disable()/tasklet_enable()=E2=80=94which wait=
s for a
currently running tasklet (TASKLET_STATE_RUN) but not a scheduled/pending o=
ne
(TASKLET_STATE_SCHED)=E2=80=94before setting local->started =3D false; (2) =
drivers calling
ieee80211_rx_irqsafe() fail to fully serialize RX against ->stop(), most no=
tably
mac80211_hwsim, where mac80211_hwsim_stop() clears data->started under
data->mutex while mac80211_hwsim_tx_frame_no_nl() checks data2->started and
invokes ieee80211_rx_irqsafe() under hwsim_radio_lock (and similarly
plfxlc_mac_rx() omits a PURELIFI_DEVICE_RUNNING check). Because the produce=
r
stack is lost across the deferred tasklet boundary, the exact caller among =
the
three in-tree ieee80211_rx_irqsafe() users (mac80211_hwsim, ar5523, plfxlc)=
 is
not recorded in the report.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D22d310a5b=
84dfcb263ee

AI patch candidate, your feedback is welcome:
wifi: mac80211: drain tasklet and serialize hwsim stop with RX
https://lore.kernel.org/all/584e55da-d7c7-452d-bc8c-524ea8f2d154@mail.kerne=
l.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+22d310a5b84dfcb263ee@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: ea77f12f2cc0 ("mac80211: remove tasklet enable/disable")

------------[ cut here ]------------
!local->started
WARNING: net/mac80211/rx.c:5675 at ieee80211_rx_list+0x3676/0x4300 net/mac8=
0211/rx.c:5675, CPU#0: syz-executor214/5630
Modules linked in:
CPU: 0 UID: 0 PID: 5630 Comm: syz-executor214 Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16=
.3-2 04/01/2014
RIP: 0010:ieee80211_rx_list+0x3676/0x4300 net/mac80211/rx.c:5675
Code: 90 e9 76 df ff ff e8 39 ae 1e f6 e9 6c df ff ff e8 2f ae 1e f6 e9 62 =
df ff ff e8 25 ae 1e f6 e9 58 df ff ff e8 1b ae 1e f6 90 <0f> 0b 90 e9 4a d=
f ff ff e8 0d ae 1e f6 48 c7 44 24 58 00 00 00 00
RSP: 0018:ffffc90000007b80 EFLAGS: 00010246
RAX: ffff888031decb80 RBX: ffff8880379e17c5 RCX: 8000000000000100
RDX: 0000000000000100 RSI: 0000000000000000 RDI: ffff8880379e1010
RBP: ffffc90000007df0 R08: 0000000000000100 R09: 0000000000000000
R10: 0000000000000002 R11: 8000000000000100 R12: dffffc0000000000
R13: ffff88804667e000 R14: ffff8880379e2e08 R15: ffffffff8bac0481
FS:  00007f77956e06c0(0000) GS:ffff88808a724000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffc86215d0c CR3: 000000003466c000 CR4: 0000000000352ef0
Call Trace:
 <IRQ>
 ieee80211_rx_napi+0x1ad/0x3d0 net/mac80211/rx.c:5822
 ieee80211_rx include/net/mac80211.h:5509 [inline]
 ieee80211_handle_queued_frames+0xe4/0x1d0 net/mac80211/main.c:452
 tasklet_action_common+0x2d7/0x490 kernel/softirq.c:1003
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 do_softirq+0x77/0xd0 kernel/softirq.c:569
 </IRQ>
 <TASK>
 __local_bh_enable_ip+0x100/0x140 kernel/softirq.c:473
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 __alloc_skb+0x1b3/0x680 net/core/skbuff.c:764
 alloc_skb include/linux/skbuff.h:1398 [inline]
 nlmsg_new include/net/netlink.h:1055 [inline]
 rtmsg_ifinfo_build_skb+0x7f/0x260 net/core/rtnetlink.c:4634
 rtmsg_ifinfo_event net/core/rtnetlink.c:4676 [inline]
 rtmsg_ifinfo+0x8c/0x1a0 net/core/rtnetlink.c:4685
 __dev_notify_flags+0x257/0x510 net/core/dev.c:10134
 netif_change_flags+0xde/0x1b0 net/core/dev.c:10167
 dev_change_flags+0x128/0x260 net/core/dev_api.c:68
 devinet_ioctl+0x966/0x1c50 net/ipv4/devinet.c:1189
 inet_ioctl+0x42a/0x560 net/ipv4/af_inet.c:1009
 sock_do_ioctl+0x101/0x320 net/socket.c:1326
 sock_ioctl+0x57a/0x7e0 net/socket.c:1447
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f7795718a8b
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 =
24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 f=
f ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007f77956e0120 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 0000000000000006 RCX: 00007f7795718a8b
RDX: 00007f77956e0180 RSI: 0000000000008914 RDI: 0000000000000006
RBP: 00007f77956e0180 R08: 0000000000000000 R09: 00007f77956e06c0
R10: 0000000000000008 R11: 0000000000000246 R12: ffffffffffffffd0
R13: 0000000000000000 R14: 00007fff1e204c80 R15: 00007fff1e204d68
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
