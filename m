Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570959;
	b=094mc3Konjy06hyT4OPFWNV/AbgoS5HrCnI/JZlDBJZ9MptiBQbbmPfghlbhN8SY3MaX
	 4qllKXgsOfQtYyGcJIAzXbmcglCitgGJEkxgi2+kNZWoYqpiQ6iUay9j1x9YMCZwM+iP5
	 RqSmhLGAkX27yyEyOFcpvP5djYJufgCRouwr7yI5S/xNBnOIIUNAm+pZShU+52GBNUkvJ
	 jQOmHn2k4tI3XylbImmlRSW9vNDfZKJShOH5kIpWvsIM1f0Z9KkSl8VUS6bveSy6YoP5e
	 x9yJ6QYxheLJD2a9EjJu71kz+DNST99DnzOzSJICNBmLav0r2OcZOmhMLjGUHadcezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer;
	bh=JxpEZlZZD7MMLOZEk+suf9e3445u9+YEybx1+vZePrs=;
	b=A044ddC54fFWxNLaKJOSDjzkfVF/MNb+adglX7jCtfXuWSr1sz/qtWt67qXKjlLDcg+C
	 +1Cd0ygu2mwcVzuMrqYTH7yDifmSh++UYNLiP2w45II7ToNvi7EaLZq6wkSxstxeLT8eq
	 zXPIfD70Dq5tsTtp+HA+t8BPPAZyWQw3Jn0/cxp/eN5GWYrqgJ4JQkY41cUqhkEzMdo/S
	 hBEWeiTbWdTFcCu96VE4rpw65tOg4Fzbho4R5VoEtewNtzajnp3R9hwimsZnNRh9Tstne
	 IcIRZ0Sl3XsNzbVOeyDpOoAyoGkW1aTdYdxaMHA0E7sjO2/0rZd5chRPlDQNtE2lgIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siZIuEK1;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199A5606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siZIuEK1
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67ea52372f7so2983092d50.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 07:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570958; x=1797175758; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JxpEZlZZD7MMLOZEk+suf9e3445u9+YEybx1+vZePrs=;
        b=siZIuEK1Dsh85t5SI+iW8ANfmUVGSc4XHSkB6M2GLRiH7sF/5lg+MJ+fAKA7sOaHP7
         uaTfKnNtrQFqoD+GMajqLHPaQ8hTxhQ22G99arqsXteTIKktS1/PtRUA+ap0plhC2SlR
         4aSBG+0l7Xg0PW2pCbt5GeX8a7McBnV3btBj5hUCyquJl0mmaApc5e3+oZORAl1lRSNx
         qFo13hM3FjHoaeKQD36IN4QCYV8sLuLag9SSiPC4kSK3VGG6soJ7k8XPwO2iwc8uaLFm
         QjQdkyvS/ot7Wd3rw4Hz2U2sQ0ysOYDVL2WnkWG9s7DSv7UxkPBHja7kr5i4wp/gMEyv
         96Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570958; x=1797175758;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxpEZlZZD7MMLOZEk+suf9e3445u9+YEybx1+vZePrs=;
        b=EuI4RjOsJ+yfKkcTYpvv8gtLQHgn5wBqxH7G0Z93gO6Uw8gd8yafDajLfuOrVankVc
         5a/jjnlLuzObHLZnDpcELSpDcB+w6aCf3W+HKf2EfjjCKuXNxP8eH5f06fsNqPEta9vN
         8hiqMedip4BeJdku5Kp8ovwN8+sNmsHo3HBTIrmc6GUgSQfdEetgZBPW03l70hVPYHge
         oMSL3XjUOS/IK4o6SVFh+LA/MZEAOHNNnIghbNXQmFNuQja1LXwxK5768FiY6NlAp1Kf
         wfuptfrD9CoicCUQw6uIKlC0jO90I5ATnMOsRnmR/dst2/QrhfTFa37ChGt6Kihn3c6+
         D9eg==
X-Gm-Message-State: AB4q+uHfdfJxdMVLUdN61H71z/urGHcN9EnkELi3rJM14eo0GYV2g0hU
	jxew5gpNFeqI590hxCA6O5dGMtrwtGYhiNC7eN3YMM9rgocngG+/j/HQ
X-Gm-Gg: AZFdTZcO1DxqRhnxIlFaYzYpQeX9t4ipPF/2hBKEG/sJTGlaCXf5t38QHGumwHCmw5N
	zLUix3nMOJQcsWwsGkR2YT/oP20BJTxvQ0RzqrseKi3VlOtRYBnAZzk4ERKk6BzqeWClSmYhUBT
	gD3iLIz9Yj5xyRT+WwWzjympQj9K0moZEbYcurYQE9M0DGPNnQgkiEisNz1ojWpafsr08y/jSLv
	E4Koqus/ZN3Q9Zcn3CpzOLrPCfmyap1do1S1GPanudwt0zSBSbDMbLVFoXb6qUjuLlJa4DeQnPj
	Lg8E+xlPy1PV5XhknI+DLcHf3oOgP0meptOKJYc9dKpHhVGnICCusGi+dqxgsVNVUG/KzR/O9hr
	IJYbi91PCkF8FeNDcEQpKeQLnBEDBjvW2BT6/RFf2Zjtv5n70MqxcREJgOPb3Gijaq1HzmMf+zQ
	lkU4f94vpjaESTafdVX4BOYfE7gDjiWluLgGAsK+ATyWYCHds1k3MMTIOV5KNHTrwd0RwjibLJw
	zXcFitMdvx5mrVwwLipaksFCPCb9LVls3bgX95mcVrSUnNVcDdAMtUws1R5J4uSJo5OXsuwn9sV
	/HMcr4A8bxEiCYEIkHveS0clJFgY6UOECocSygIbj5P71jhVGxxE8bgbwCwj1/G1fM7w2mqdgf9
	NrZTAUAP1osdn
X-Received: by 2002:a05:690e:140c:b0:67c:744:f66e with SMTP id 956f58d0204a3-67f6ebfadfemr3181770d50.9.1796570957879;
        Sun, 06 Dec 2026 07:29:17 -0800 (PST)
Received: from smtpclient.apple ([2600:1700:a136:4000:20d5:e33e:b717:3d00])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be017fdsm3381476d50.3.2026.12.06.07.29.16
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:29:17 -0800 (PST)
From: Hatem Alamir <hatem.alamir.90@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: ath10k: WCN3990 (HL2.0) firmware asserts in
 _wlan_mgmt_local_send_by_pmac after monitor vdev up
Message-Id: <FB65F4B3-E663-4BF8-90B5-4F6731EB8776@gmail.com>
Date: Sun, 6 Dec 2026 10:29:06 -0500
Cc: linux-wireless@vger.kernel.org
To: ath10k@lists.infradead.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi,

On a WCN3990 (SDM845) device, putting the interface into monitor mode
reliably crashes the firmware about 1-2 seconds after ath10k sends
WMI vdev up for the monitor vdev. Without vdev up the firmware stays
stable, but no frames are received. I'd appreciate any insight into
what sequence this firmware expects for a monitor vdev.

This follows up on the August 2024 thread "[question] is it possible
to enable monitor mode /packet injection on wcn3990":
https://lists.infradead.org/pipermail/ath10k/2024-August/016000.html

Hardware/software
-----------------
Device:   OnePlus 6T (fajita), SDM845
Chip:     wcn3990 hw1.0 target 0x00000008 chip_id 0x00000000
Firmware: QC_IMAGE_VERSION_STRING=3DWLAN.HL.2.0.c8-00025-QCAHLSWMTPLZ-1
          qmi fw_version 0x200e0019, build timestamp 2018-09-28 06:17
          firmware ver 1.0.0.570 api 5, htt-ver 3.56 wmi-op 4 htt-op 3
Kernel:   Mobian linux-6.12-sdm845 6.12.90-1 (uname -r: 6.12-sdm845)
          CONFIG_ATH10K_DEBUG=3Dy, debugfs=3Dy

Reproduction
------------
  ip link set wlan0 down
  iw dev wlan0 set type monitor
  ip link set wlan0 up
  iw dev wlan0 set channel 6

(Same result using airmon-ng, with NetworkManager and wpa_supplicant
stopped.) Normal station mode works fine on the same firmware.

Crash
-----
The assert is identical on every run:

  qcom-q6v5-mss 4080000.remoteproc: fatal error received:
  err_qdi.c:456:EF:wlan_process:1:cmnos_thread.c:3921:Asserted in
  wlan_mgmt_local_txrx.c:_wlan_mgmt_local_send_by_pmac:409

With remoteproc recovery enabled, ath10k recreates the monitor vdev
after each restart and the firmware asserts again, so it loops (I saw
"handling crash #23"). After a recovery, fw_stats reads back with all
rx counters at zero and tcpdump sees nothing.

Log excerpt (debug_mask=3D0x12, prefix "ath10k_snoc 18800000.wifi:"
trimmed; from the broadcast-BSSID run below, the unpatched sequence is
the same plus the txpower lines noted further down):

[  347.390852] mac vdev create 0 (add interface) type 4 subtype 0 =
bcnmode per-skb
[  347.390871] wmi tlv vdev create
[  347.401418] wmi tlv vdev 0 set param 48 value 0x1
[  347.415654] wmi tlv vdev 0 set param 1 value 0xffffffff
[  347.416127] mac chanctx add freq 2412 width 0
[  347.416176] mac vdev 0 start center_freq 2412 phymode 11g
[  347.416190] wmi tlv vdev start
[  347.432165] WMI_VDEV_START_RESP_EVENTID
[  347.432383] wmi tlv vdev up
[  347.432402] mac vdev 0 cts_protection 0
[  347.432411] wmi tlv vdev 0 set param 26 value 0x0
[  347.448796] mac chanctx unassign vdev_id 0
[  347.448842] wmi tlv vdev down
[  347.448892] wmi tlv vdev stop
[  347.453172] WMI_VDEV_STOPPED_EVENTID
[  347.453293] mac chanctx add freq 2437 width 0
[  347.453328] mac vdev 0 start center_freq 2437 phymode 11g
[  347.453342] wmi tlv vdev start
[  347.464209] WMI_VDEV_START_RESP_EVENTID
[  347.464519] wmi tlv vdev up
[  347.464551] mac vdev 0 cts_protection 0
[  347.464565] wmi tlv vdev 0 set param 26 value 0x0
[  348.507745] qcom-q6v5-mss 4080000.remoteproc: fatal error received: =
... (assert above)

The quiet mode command does not appear in this sequence, so this looks
different from the quiet mode crash discussed in "[PATCH 0/2] ath10k:
WCN3990 firmware workarounds for WLAN.HL.3.2".

Experiments
-----------
1. Unpatched: assert ~0.1-2 s after vdev up, recovery loop.

2. Monitor vdev excluded from ath10k_mac_txpower_recalc(): without it,
   the monitor vif's bss_conf.txpower of 0 (not INT_MIN) makes the
   driver log "mac txpower 2g: 0, 5g: 0" and send pdev params 3 and 4
   as 0. With the change those commands are no longer sent, but the
   same assert happens. So the zero power limit is not the cause,
   though skipping monitor vdevs there may still be worth doing.

3. vdev up skipped for monitor vdevs on WCN3990 (in
   ath10k_mac_op_assign_vif_chanctx, with the matching vdev down in
   unassign guarded by arvif->is_up): no crash for several minutes,
   logs clean, but no frames in tcpdump.

4. vdev up sent with an all-zero BSSID instead of vif->addr: same
   assert.

5. vdev up sent with the broadcast BSSID: same assert.

Diffs for experiments 2 and 5:

diff --git a/mac.c b/mac.c
index 97e0a75..b82cfa6 100644
--- a/mac.c
+++ b/mac.c
@@ -2999,6 +2999,12 @@ static int ath10k_mac_txpower_recalc(struct =
ath10k *ar)
                if (arvif->txpower =3D=3D INT_MIN)
                        continue;

+               /* monitor vdevs don't have a meaningful txpower (it =
stays 0),
+                * and a 0 limit crashes WCN3990 firmware when it =
transmits
+                * its own management frames */
+               if (arvif->vdev_type =3D=3D WMI_VDEV_TYPE_MONITOR)
+                       continue;
+
                if (txpower =3D=3D -1)
                        txpower =3D arvif->txpower;
                else
@@ -9001,7 +9007,16 @@ ath10k_mac_op_assign_vif_chanctx(struct =
ieee80211_hw *hw,
        }

        if (vif->type =3D=3D NL80211_IFTYPE_MONITOR) {
-               ret =3D ath10k_wmi_vdev_up(ar, arvif->vdev_id, 0, =
vif->addr);
+               /* Experiment: WCN3990 firmware asserts in
+                * _wlan_mgmt_local_send_by_pmac when a monitor vdev is
+                * put up with its own address as BSSID.
+                */
+               static const u8 bcast_bssid[ETH_ALEN] =3D {
+                       0xff, 0xff, 0xff, 0xff, 0xff, 0xff
+               };
+               const u8 *bssid =3D QCA_REV_WCN3990(ar) ? bcast_bssid : =
vif->addr;
+
+               ret =3D ath10k_wmi_vdev_up(ar, arvif->vdev_id, 0, =
bssid);
                if (ret) {
                        ath10k_warn(ar, "failed to up monitor vdev %i: =
%d\n",
                                    arvif->vdev_id, ret);

Questions
---------
- What does _wlan_mgmt_local_send_by_pmac:409 check in this firmware
  branch, and what is the firmware trying to transmit on a monitor
  vdev at that point?
- Is monitor mode supported by WLAN.HL.2.0 firmware? qcacld-3.0 on
  Android is reported to support monitor mode on this chip family
  (con_mode=3D4), which suggests it is, if driven differently. Is there
  a vdev/pdev parameter or command ordering ath10k should use for a
  monitor vdev on WCN3990?

I can test patches on this device and collect a firmware dump
(coredump_mask) or further logs if useful.

Thanks,
Hatem Alamir=
