Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996001;
	b=XblgwFMaAQ32EeRuScpP27/aJjZklnZ8rN09jaMHkU7wIdDBFu/IhIPVHmF2l4Uz2D3d
	 tz5x4mt6vMejQTZXAgeddxYs9LZFau7jZXMT9q0atcg4xnDfsT/MSLzb8waSlqJMncZQy
	 s9AG8RHPx7ZjZcWpOg7w1IUa+Kah56s4hHQpt4XAGtPD7+etpnP3EUr6lEsIb/R/ydAH9
	 f+tx6Qcm3FC2GItl3bHt/5bZBHmJ2Q6Z+XOeOgElsspJs/Itfa96KCrRyDXhBrmyOzNsd
	 yYlCN364UHe+qe8xhJFT27qyYaDraj8Z32bFHsaoj1X2un3JatFQXgwsAbOSrsody/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996001;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ls4YshGNnRvp/iGgWBjBA4BJNUf6cfjoNW/aOqTNo24=;
	b=D5yXytP9WOAZomEZEnofNoZEgd9kAVuH6AUnfHEsO8Mt8klvD/GokP1BhBwsPFzXwr8t
	 iGUM+1jf9FTMZquuJ+tlnT/8lgeyvPTITQob6fODUJA49g+nuix1jkN9g0NCKIngd3Vpm
	 G22ySKbfDXX2R6jS8gb0fgSay1RIqKKIjVqM9M9kGicc305l8Hv9yv/LI4LEmf/JrJEAT
	 fln/h8+3aJW0aaVbuQhrzEw06EggsSXpq756BWhrnOa6zu8xMAb7z1LxWQC+yBkKN3g3+
	 K5SoRpsRp8kUIEjuF9Bf4OAW93FOjUxaLa08LItb+rWi6B72IXph7mX1mpd97BAlHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=geLxTwgW;
	arc=none smtp.remote-ip=95.215.58.178
Received: from mta1.migadu.com (out-178.mta1.migadu.com [95.215.58.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1874F606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1874F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=geLxTwgW
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ae4LFmGMA5Asfxl579nhhTMsd+26sKD07J0cZv9qB60=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797995998; v=1; x=1798600798;
 b=geLxTwgWKvy5fzDPrEv9UvTnjKnVaVXv26/Wdt64K1C8hk1XaHrb0/3KXY0yJZ1Ak2wdBZMo
 K/8F//ZFTA5cAfs2PMWW+VHw48r1dTdsM3Ijst7ZIagLFR0U6mxbHb0JodmOagm5Me0z92R3sEn
 vMW1ZaLPu0fDQ1HpKMZGNaxY=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 311643df353dc83e;
	Wed, 23 Dec 2026 03:19:58 +0000
X-Mizu-Trace-ID: 311643df353dc83e
X-Migadu-Flow: FLOW_OUT
From: Chenguang Zhao <chenguang.zhao@linux.dev>
To: johannes@sipsolutions.net
Cc: greearb@candelatech.com,
	linux-wireless@vger.kernel.org,
	Chenguang Zhao <zhaochenguang@kylinos.cn>
Subject: [PATCH linux-wireless 0/2] wifi: mac80211: fix stale debugfs dentries after reset
Date: Wed, 23 Dec 2026 11:19:55 +0800
Message-Id: <20261223031957.368137-1-chenguang.zhao@linux.dev>
X-Mailer: git-send-email 2.25.1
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
Content-Transfer-Encoding: 8bit

From: Chenguang Zhao <zhaochenguang@kylinos.cn>

Writing the phy debugfs reset attribute suspends and resumes
mac80211. drv_remove_interface() recreates the per-interface
debugfs tree by removing the netdev directory recursively, but
two kinds of dentries under that directory keep stale pointers:

- sta->debugfs_dir for stations that are still associated
- sdata->debugfs.default_*_key for the default key symlinks

A later ieee80211_stop_ap() first flushes stations and then
removes link keys. ieee80211_sta_debugfs_remove() and
ieee80211_debugfs_key_update_default() then call debugfs_remove()
on those stale dentries, whose inode is already NULL, and the
kernel faults in down_write().

Calltrace:
 WARNING: CPU: 10 PID: 4295 at net/mac80211/pm.c:171 __ieee80211_suspend+0x55c/0x590 [mac80211]
 Call Trace: reset_write+0x44/0xb0 [mac80211]
 BUG: kernel NULL pointer dereference, address: 00000000000000b0；Oops: 0002 [#1]；RIP: down_write+0x38
 Call Trace:
 simple_recursive_removal+0x5c/0x420
 debugfs_remove+0x54/0xa0
 ieee80211_sta_debugfs_remove+0x21/0x40 [mac80211]
 __sta_info_destroy_part2+0x1b0/0x310 [mac80211]
 __sta_info_flush+0x219/0x360 [mac80211]
 ieee80211_stop_ap+0x24e/0x480 [mac80211]

This can be reproduced with mac80211_hwsim and
CONFIG_MAC80211_DEBUGFS=y:

  1. modprobe mac80211_hwsim radios=3
  2. start an AP with hostapd on wlan1, then use wpa_supplicant
     to associate wlan0 inside a network namespace
     (station dump shows 1 STA).
  3. echo 1 > /sys/kernel/debug/ieee80211/phyX/reset
  4. kill hostapd

Patch 1 is Ben Greear's unmerged fix from March 2026. It clears
sta->debugfs_dir before the recursive delete, so the station
teardown path no longer touches the removed dentry. That is not
enough on its own: ieee80211_stop_ap() then continues into the
default key symlink removal and hits the same NULL inode.
https://lore.kernel.org/linux-wireless/20260311230730.163348-11-greearb@candelatech.com/

Patch 2 clears those symlink pointers before the recursive
delete, and recreates the unicast/multicast symlinks after the
directory is rebuilt.

Both patches are needed. stop_ap() always tears down stations
before keys, so fixing only the station path moves the crash to
the key path.

Ben Greear (1):
  wifi: mac80211: Ensure sta debugfs is not double-freed.

zhaochenguang (1):
  wifi: mac80211: clear stale default key debugfs symlinks

 net/mac80211/debugfs_netdev.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

-- 
2.25.1
