Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133932;
	b=XGOpVTPLzzsB1pzMCQibf9oKYyaVqU2Hn2ZdZABpVB2mIqcUp9LRcul8o7Rh3smZGCCn
	 Rt5j9a0L+ckGZ7V6MReah5ZGWj/0+u3JTaudrG/CQqO9lu3w3sCBfWkQ9AKKWFGv+ksIm
	 22YbfNFR4vR5HhS2+8ZCkqUiBC6/eW53K7GiljlBp/sVq7JD0KEehCVJ1QlSJBjHYZhCx
	 8SG6PapZTYgBjXj+FgFQ0bUMr7WnSJKUkdByyva2Z47i2dvPxge1FINVuzoQuIwKrWYHq
	 bke8334qU4ZEihDdxLg2UUc0o1SXALluAZ7SfZKEFxvN5RaQIMBtGqYhXD+b1lQqN4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Kih1c8dd0QYu4DurFcdn8LmdO+NoUYwWf4FQw1H9xiY=;
	b=PUnxzJ1uPICm3sLBfp0C5AmQR4XnsYQ20gFoJv2V5z3ym1GBZaTdquxv0PvAd/IjhmeD
	 9xahc4S0U4gWMr0/8eiy626l+aA4xO39+uBOlwmEIYaBWFUlkZV4APc8s1bjnDngbSicO
	 lcKCYYngaBEjL5bEZmtUCX0vEOWiG2FIrb99sEtsjj9gJNwTn0+zQwmIWeWW9WNPkDZw+
	 KrT1X8JLI5FpnZdcQDJI5Sxv3/Nuv9U4Yf224xo4IepAwpyvyMNpI3mUKz9SPEKoTw7Qf
	 xri4LOhlzlqR7mqhvJeHK86OqSKZ04boTAoSWNKqEbvFqB7veinTNLqvuMm5VlEjGPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Bix/59UA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AHOfEV9I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD356606A687
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 14:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD356606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bix/59UA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AHOfEV9I
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1m0g1172645
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 14:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Kih1c8dd0QYu4DurFcdn8L
	mdO+NoUYwWf4FQw1H9xiY=; b=Bix/59UALjgGSBiyXV8wF4D/aIgaU443Mg4aIi
	yWqEQWBjiEZGwsJb1NZ3lASgIRZ2zGlfF0B5ew+/MmkFR4PXbuz6oNKRdTfvu3sX
	tTsCNBHIncqIj6OVXZ1L6VvChY92nQpO+8iuKhxhQQVXfRoDw6I9he7s15J9ToP/
	jTf6bzwN9+ll6thexx605tF0V9VsyU6KyPi0CxGN1k93Hab0WMKlkY8uS09rwsBM
	3a8op98VyOYfAfTOi1x5dvWief7d7nqIZDUezokziZmfNTq+G+OftPIlZEQw+ptL
	KERyvljn6MyYw6I1q4nw6pUWYJj0v0yS12VNVsjL6lKt7Y/g==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2bv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 14:05:30 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b50256700cso169035487b3.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 06:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133930; x=1796738730; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Kih1c8dd0QYu4DurFcdn8LmdO+NoUYwWf4FQw1H9xiY=;
        b=AHOfEV9IkgHFtueFq+HIUIT37P3VkXv6EydJgTdk7356XSFJgJTxWhbG0WgTGQOymg
         lgWKEruPdL8PR3WRwK6e+6GnkSpUTVefxzbc0I3IMhxXKfgJlzczRtfZH4wwshslaM08
         K2n09QdAp/ZEREWkvN/5fR+dKgoSgjDeqMnTIE0hNS3TWl7sq4qBEVit+Yv2VZa5g5Qk
         F7XriH5G/IJF6F2OF70vjG4LdzHXzt3SPbYLHKt13AtDDEbserFvp+ssKdqJcbP6y+0Z
         Ryxjn3/zlS2hXYHR3Ww4G1tHlMMxaQNNL4C15ogED9GUqqPAFV4G7BHH+IBAqIrw/ze9
         5rhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133930; x=1796738730;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kih1c8dd0QYu4DurFcdn8LmdO+NoUYwWf4FQw1H9xiY=;
        b=BJyc5V6AT3tJClYg5AJcly5qe3NxksSYs6nDjXLJP+0FDb1OlxDfZF2a2Tv7hoL9lG
         m4xGlO+wGn3hUzog1yXCpUD3Fq5nL3/Up8upKMP4Z4WcxbJYfk0Ac0/+t1duJIkTkxvN
         wFvbB47TlsZe95hGNgo/C//qF9YAqj2EtZhq/rCvbNij4Mud16z9wF5wuNbHnBVOBQk2
         xGV+riBvf7jYRfUSU04ifAzffFvTORHE07EGVRDX3EP6t9pTUGmaYcG9WVoCF9zZJn4d
         /WVGucz3a5IILhJjK43zpUaDaqsZeSPtoFxik/9d/PdlN7qpl+IBYT6vlY/my6XjkVN9
         Ce5w==
X-Forwarded-Encrypted: i=1; AL+hErFr3KRydXA40EC5yrqGlWqIjG3pT4dHmrHf4BXKjkY4ryvmXfz322iBbHi3Hb/GDw+pwM9+kZuclIRB9aMTwA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/5SM37vDgqKFyC1h3AMwHEee0FS+o7Y9d0GrnfpgwALsPaHbX
	Gent77Dr+HcPoAaGEjeX9wlW1Hg2vUOZTMwkFy+mlLLRXK8bI5ej9yRrANvnPaIjTsevsYTJccO
	4NX7c+XONXXGHnICQVzL7KCdADooGZQdhdF50MyD4gy6ylz8vqi6GaI7IFvIJ7px1U8d77Q==
X-Gm-Gg: AZFdTZdcttVAoPoytpDNTm9b8xJdjKsCWPO4nbWe5vDE0Iucdhmh7KsQNhv3KQaoSOI
	q8JshikZ+qFV0ek7nLYOJKbUfqYvGrEC2UXZqefBmW/xexR9DlD/RhVk5opTHbiLH6BLQ+G2nRq
	IBIxf6BcbcCrAIllh3l3Tm5SHFzYTXlNmAJvaXCqRBZXYggvTfMFaKj4Eqqnic8YT6nMwNo5Bz7
	4a5YFl/asPA6zhWGT5nv2cGLqENxALhFFvbP9+GPXw5DWQYeYPFfVabzn5K5NfVbOlWC9d0sIIb
	kNzBybEAMgkm/tsZgHtu2P5OkIRraQhwoo40yRwNs8BmnZsLwf+uDDKrjH5vpT0+ln4CXxumm6y
	PRBeqNh2kRdW6yxxeOAsvMGAXC+6OhpEebpYua6G4vOvynWRsAsOWQVZ0NwOKiskrWffMt0ykVF
	0H7oa07rRq3dy9mU/lP8SOxlRUIQTlFQsqPwZMmvh6kC0Va+cEszKTXYGQ+1Vi3tRQi/o0LiGB5
	cqMNo16yDDvpIvXckL/hyq8Q86r
X-Received: by 2002:a05:690e:1388:b0:679:887f:a2af with SMTP id 956f58d0204a3-67df44fab05mr15846357d50.126.1796133928238;
        Tue, 01 Dec 2026 06:05:28 -0800 (PST)
X-Received: by 2002:a05:690e:1388:b0:679:887f:a2af with SMTP id 956f58d0204a3-67df44fab05mr15846271d50.126.1796133927502;
        Tue, 01 Dec 2026 06:05:27 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm538404065e9.3.2026.12.01.06.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:05:26 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v14 0/2] Support for block device NVMEM providers
Date: Tue, 01 Dec 2026 15:05:23 +0100
Message-Id: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIACPUDmsC/33STU7DMBAF4KtUWZNqZvzPinsgFk48phFtAw1Eo
 Kp3Z9JNIhmzsWRL/mw/v2sz8WXgqXncXZsLz8M0jGeZoH7YNf0hnl+5HZIsNARkQZNvu+PYv7V
 xas/ziU+t7hR49l2KITay6f3Cefi+i88vMj8M0+d4+bkfMOOyWqVmbKG1MZFiZzBAfBqnaf/xF
 Y/9eDrtZWgWcaZVMeAKhUTpMjpOyaDSXFHUqlgo76JE8WQ9ZgMxKlNR9FYJhaJF0cYhse2Ielt
 RzEZBKhQjSjAMEnXOOUBFsRuFyrtYUTKQZJL6pG2qKG5VHGChOFFUZk9gOEP0FcVvFVUofnmRj
 6yoy70OtZ8OG0VBoYTlRY6CMh5d6nJFQVgZD7asHSyNYRN8R9FIeDVnrS8CmtJZ+pu9FLd3Ont
 XSxjXAiNC+d24NDjrSFHqB/84auNQGTIuHQ42Z5YSB6XoD+d2u/0CD0RlJwQEAAA=
X-Change-ID: 20260428-block-as-nvmem-4b308e8bda9a
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX5URN+r8Tsan2
 cr0lLx9lKcB532A96jEGW+yF6JQns/PhnfPY45+rAdAcY0nRa77BDJOps230Pkpo6ku/vSYabmc
 8gbTnuLKwTnFesLxsy0CaMyKl7mxAHVX1EVK2JTPevhn41XcKy3vXweJeAJaVbm4/zUFbMqhLXn
 aZHpKZHkMwMDDUeh7MebQkWo/NAGzUfe5JqfO6hWMWTLl8u0jj0j9pbsh7gbeFvNMZTbr6ZCqaD
 7pgFFN2PJNjgHFg9B1LCVnpD0whHaJzUI2Q8SCxBPQL/jZ/3S1NuA8cctiE55iDtqQ+24CrIJf0
 jhBM0tary8ORz0071N5hNyWlIsOlzZU39i77mqx5qYjf9aTaJsTpcWPaPynVhPKix6kBWCUoelV
 uzQE1cEYq7iKm26mhqwRGOpxP6WZT4u1Q+8vidhein1t7KB1uEavfxiN84V0rqBdSMx5iE8EQkn
 0XQSf30yEStSMs8dE1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX2Su7ptQVhbW2
 d1h0ee23YpjykBRD9JVKxbazWg1428WJhW1vPFG48iGe/3F/TjKNXQID1dPyUc7kpxWxpFkXyeY
 Zus2v8SaviIKDbmUmT15KuXSoVVj4PA=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ed42a cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=VT4XjZGOAAAA:8 a=EUspDBNiAAAA:8 a=apf0VGGLHbyTFu-UK7oA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-ORIG-GUID: Ag6maR4hvVeFpXuiOXXLATrRh3sKpP9Z
X-Proofpoint-GUID: Ag6maR4hvVeFpXuiOXXLATrRh3sKpP9Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055

On embedded devices, it is common for factory provisioning to store
device-specific information, such as Ethernet or WiFi MAC addresses,
in a dedicated area of an eMMC partition. This avoids the need for
and additional EEPROM/OTP and leverages the persistence of eMMC.

One example is the Arduino UNO-Q, where the WiFi MAC address and the
Bluetooth Device address are stored in the eMMC Boot1 partition.

Until now, accessing this information required a custom bootloader
to read the data and inject it into the Device Tree before handing
control over to the kernel. This approach is fragile and leads to
device-specific workarounds.

Rather than adding a new NVMEM provider specifically to the eMMC
subsystem, the new support operates at the block layer, allowing any
block device to behave like other non-volatile memories such as EEPROM
or OTP.

This series builds on earlier work by Daniel Golle that enables block
devices to act as NVMEM providers:
https://lore.kernel.org/all/6061aa4201030b9bb2f8d03ef32a564fdb786ed1.1709667858.git.daniel@makrotopia.org/

Note that this is currently limited to MMC-backed block devices, as
only the MMC core associates a firmware node with the block device
(add_disk_fwnode). This can be easily extended in the future to
support additional block drivers.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v14:
- block/blk-nvmem: read through the block device page cache instead of
  opening the device, so that a read never takes disk->open_mutex. This
  also drops the per-read BLK_OPEN_EXCL open, whose only purpose was to
  keep other exclusive openers away (moved to bdev_open). 
- block/blk-nvmem: with that out of the way, register and unregister the
  NVMEM device synchronously again. The v13 ordered workqueue is gone,
  and so is the window in which the NVMEM device outlived the block
  device it is a child of (sashiko)
- block/bdev: refuse exclusive openers of a block device that provides
  NVMEM cells, which is what the per-read exclusive open was really
  meant to achieve. Plain openers are unaffected (Christoph)
- Link to v13: https://lore.kernel.org/r/20261123-block-as-nvmem-v13-0-96ffe1f59332@oss.qualcomm.com

Changes in v13:
- block/blk-nvmem: defer the NVMEM registration and removal to an ordered
  workqueue, fixing the self-deadlock on disk->open_mutex when a layout
  driver reads the device from nvmem_register(), and the ABBA deadlock
  between disk->open_mutex and nvmem->srcu in nvmem_unregister() (sashiko)
- block/blk-nvmem: use bdev_fput() to yield the exclusive claim
  synchronously instead of deferring it through fput() (sashiko)
- block/blk-nvmem: sample the block device size when queuing the
  registration, so that the validated value is the one handed to the
  NVMEM core
- Link to v12: https://lore.kernel.org/r/20261102-block-as-nvmem-v12-0-f4a2a681087d@oss.qualcomm.com

Changes in v12:
- Simplify the series and remove consumer changes (BT/Net) that will be
  submitted separately.
- Link to v11: https://lore.kernel.org/r/20261015-block-as-nvmem-v11-0-f890ac74f87d@oss.qualcomm.com

Changes in v11:
- Rebase on linux-next + resend
- Link to v10: https://lore.kernel.org/r/20260806-block-as-nvmem-v10-0-be598b2a5606@oss.qualcomm.com

Changes in v10:
- block/blk-nvmem: simplify read error handling (Christoph)
- block/blk-nvmem: verify dev_t wasn't reassigned before reading (sashiko)
- block/blk-nvmem: drop __free() cleanup for explicit of_node_put() (Christoph)
- block/blk-nvmem: init static nvmem_config fields at declaration (Christoph)
- block/partitions/of: fix fwnode ref leak on skip/abort/error paths (sashiko)
- Link to v9: https://lore.kernel.org/r/20260730-block-as-nvmem-v9-0-f72935817dbf@oss.qualcomm.com

Changes in v9:
- Add nvmem support for partition blocks, not only disk (Christoph)
- Prevent concurrent exclusive access to the block device on read (Christoph)
- Add comment about nvmem being a side channel for block device access (Christoph)
- Link to v8: https://lore.kernel.org/r/20260703-block-as-nvmem-v8-0-98ae32bfc49a@oss.qualcomm.com

Changes in v8:
- block: Fix bdev->bd_nvmem on registering failure (sashiko)
- net: of_net: of_get_nvmem_eui48() now also rejects all-ones cells (sashiko)
- Bluetooth: mgmt: account for HCI_QUIRK_USE_BDADDR_NVMEM in
  is_configured() and get_missing_options() (sashiko)
- Reword blk-nvmem KCONFIG help text to satisfy checkpatch
- Link to v7: https://lore.kernel.org/r/20260701-block-as-nvmem-v7-0-3fe8205ef0a8@oss.qualcomm.com

Changes in v7:
- Rework bindings/dts so that the eMMC boot partition can be a nvmem fixed-layout
  and not a child of fixed-partition. (Rob)
- Add Support for fixed-layout as the nvmem device node itself
- Remove "block: partitions: of: Skip child nodes without reg property"
  This is no more required in this series and will be submitted separately (Rob)
- Add missing linux/cleanup.h and linux/device.h includes (Bartosz)
- simplify nvmem_register() error path using dev_err_probe() (Bartosz)
- nvmem_device forward declaration to blk_types.h (Bartosz)
- Add hci_dev_get_bd_addr_from_nvmem() kernel-doc for return value (Piotr)
- Link to v6: https://lore.kernel.org/r/20260629-block-as-nvmem-v6-0-f02513dcd46d@oss.qualcomm.com

Changes in v6:
- blk_nvmem_add() returns int, error properly propagated (Bartosz)
- Redundant if (bdev->bd_nvmem) guard removed in blk_nvmem_del() (Bartosz)
- Size guard changed from UINT_MAX → INT_MAX to avoid signed overflow in config.size (sashiko)
- BLK_OPEN_RESTRICT_WRITES removed from blk_nvmem_reg_read() (sashiko)
- Link to v5: https://lore.kernel.org/r/20260612-block-as-nvmem-v5-0-95e0b30fff90@oss.qualcomm.com

Changes in v5:
- Fixed ath10k binding issue + extended commit message (Krzysztof)
- Moved blk-nvmem handling to block core instead of a class_interface
  This allows correct/robust integration with block device life cycle (Bartosz).
- block: partitions: of: Skip child nodes without reg property (sashiko)
- Link to v4: https://lore.kernel.org/r/20260609-block-as-nvmem-v4-0-45712e6b22c6@oss.qualcomm.com

Changes in v4:
- Fix squash issue (dts commit incorrectly squashed) (Konrad)
- Use devres for nvmem resources (Bartosz)
- use __free() destructor helper when possible (Bartosz)
- Fix value return checking for bdev_file_open_by_dev
- Link to v3: https://lore.kernel.org/r/20260608-block-as-nvmem-v3-0-82681f50aa35@oss.qualcomm.com

Changes in v3:
- Fixed missing 'fixed-partitions' compatible in partition (Rob)
- Fixed clashing nvmem cells, document calibration along mac (Sashiko)
- Remove workaround to handle dangling nvmem references after
  unregistering, this is a generic nvmem framework issue handled
  in Bartosz's series:
   https://lore.kernel.org/all/20260429-nvmem-unbind-v3-0-2a694f95395b@oss.qualcomm.com/
- Validate mac (is_valid_ether_addr) before copying to output buffer
- Link to v2: https://lore.kernel.org/r/20260507-block-as-nvmem-v2-0-bf17edd5134e@oss.qualcomm.com

Changes in v2:
- Fix example nvmem-layout cells to use compatible = "mac-base"
- Squash WiFi MAC and Bluetooth BD address consumer patches into the nvmem layout patch
- Fix possible use-after-free in blk-nvmem: bnv (nvmem priv) linked to nvmem lifetime
- Simplify nvmem-cell-names from items: - const: to plain const:
- Factor out common NVMEM EUI-48 retrieval logic
- Reorder changes
- Link to v1: https://lore.kernel.org/r/20260428-block-as-nvmem-v1-0-6ad23e75190a@oss.qualcomm.com

---
Loic Poulain (2):
      block: partitions: of: Attach partition fwnode to the block device
      block: implement NVMEM provider

 MAINTAINERS               |   1 +
 block/Kconfig             |  11 +++++
 block/Makefile            |   1 +
 block/bdev.c              |   7 +++
 block/blk-nvmem.c         | 121 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  18 +++++++
 block/genhd.c             |   4 ++
 block/partitions/check.h  |   1 +
 block/partitions/core.c   |  25 ++++++++--
 block/partitions/of.c     |   3 ++
 include/linux/blk_types.h |   4 ++
 11 files changed, 193 insertions(+), 3 deletions(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260428-block-as-nvmem-4b308e8bda9a

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

