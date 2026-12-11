Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003464;
	b=bG0TSG18dVwokJm1gmp3vA2qOgGQofqVPd+U9egXH2QriEvmgtcnoSITqrNzF58Da0ul
	 x8TvkpCdTXPpdOm1Eg9Ak+1UfJpJ0JgdA35VbnATPBQbnwWWfD+Usl2U/CQ8TnRjgUBq4
	 p05bsrflYZWe2zCvy5FRG6NsFVAY/ytcsuNGHt6xrMwD6UieMzMI7NKB/Ef1HhlVkvzJt
	 J+1MHNiEi7z0ejI7mr037ws8Em/4exZsdR/fOwaRskkuuqHkDh7B9p4hP53T01SGVg1cz
	 J76K0y3tPZB1ZczEwr9DOX9Dj1aFmKTjR/GM3aiEdKio/7f3WFk7BdNyqXwSAJP5Qxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QQXGnH5gLUjBp2ICSQShFdQ070sUHoE2KtTz753TFIE=;
	b=rqwCbKE3QI5/HJPj7r03fUnL25nBfVZ/68eN4gjJwTNzOOjrbb8H0C+D7OhvdE7F8apj
	 oTNXro4GIbvN0uS3E7hdJtQwv/+ItB2g1eCJWHdRK5v3KzfxtSKJixWXI9zekVVGTHvHB
	 OH12NwINEw5hbGyVWcB60v5qdoS30FvxVQpm/QEKJxQO+hwI/h24H/CIPT7QdAzzNHezj
	 jXGMkqAIo6h98d6Y/FOLfqil4vlqr8/Pcc1VPk5tDehKjUBc2EK/M6oS2MKcGPSxrzzqJ
	 /Fu64D80Ezj1FRsg2L+eNhC7AgpSEN9oxXdi9+Ot7Eti1YcGZnvzSAGdDn66uxzkWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n7I/er+l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iF+J9Pbg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89AE606A330
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89AE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n7I/er+l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iF+J9Pbg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvWYN3775345
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QQXGnH5gLUjBp2ICSQShFd
	Q070sUHoE2KtTz753TFIE=; b=n7I/er+ls5kkGccePTsFn79/sw6PN3eFfBMxko
	UPk+B7XfyccUIYH1CRHRbapXENRujlfUcobgH8Q2jxaMo3+JevTXi9esxFbDUTqO
	9MSzvCYMLDs9NdaWvVVPt3GR6mpmVqIujO+BoQ4QFruHvzX8n7sarq/bTlXc7TRt
	J15HU2u1Nn6rpwifaeiYrRVE9UcVzqMqzhBsYEX2xAKsOCwLHKRsqxnSM8t8FIL2
	MNxAW4q0vLhsXkTkicwOduCib2G7fpxIqi9QDXBHBPBTREkEGBd66RgAWF9xgCoB
	qeN/HhFx0g+48C7yr8YBU1yLQ0MACo645tr6Ab5jEcSdfXIw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3m2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-537548d4bc0so26274731cf.2
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 07:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003462; x=1797608262; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QQXGnH5gLUjBp2ICSQShFdQ070sUHoE2KtTz753TFIE=;
        b=iF+J9PbgTNIieCGXB0px0IGLE+c+jrusxRQ6VA3QJwM97m/fsbb/tnEa7sCE+dFcYf
         AuBgUmug08TRWI7np5kJtE/tzTuHWvxA4otUXQ9P0lIzqM8//jP05V/bfJldmcrEwj2D
         2yhD7CS8l9CoK8tMwKvGUs490FU7HnfLoRnhv+zrQOhdanAofnVBcGAcDY0n5A7Km064
         4+ucgNx0Qi0KK6FJas2XMp0Y3SbXUHnu+ZTSe1B+QtkmW6Pv563M4zqAyCgziCoe9DdX
         oEVBc/R8xliyaoMjXVKPD/3uHFHo0t1hmYh5hoFDRPU1XiyRtWV69Z7oLiUSxlQCooMN
         3z3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003462; x=1797608262;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QQXGnH5gLUjBp2ICSQShFdQ070sUHoE2KtTz753TFIE=;
        b=zi1WtrofAyyZwEmShhV5OlZoBat4M6l3NQP13SJQ3zgEg29FUOqUWXhS+/Dc1YCxXN
         C8VrS/EuESUZRsxxjbYP+Rkqx1+Wx6WOBLiNkBt4fQqnn1Sog+XLui3nR1uBWWYNXkZ7
         i0EHS8BWvj0PHgA4TCszaTT5Flo60ZmL+hc9pGma+et3KyCzbsycCZWdhp/VCoX4Y7uk
         lvBGDpNBOWjPWSIxExlbXarOTUNjN8YOtSHg6x1wYQdXXBRcfa5CCzPbm6TqMZKwVB7J
         IZSlE+E9J6q5So3OrEN+gCYgsWo7SpZ3d5P7qtpZCriWhB3VV+SldMaolTGoDwXBE0Cf
         qi/A==
X-Forwarded-Encrypted: i=1; AL+hErHM39ok51SX0vxLbZZR4NvIWx5hZv4U2Zmkkofv0vYmCQVKKN0oKLBURYkUSmNSl3fbfTEa2o5mvaZ5QXf1Fg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9fddPFZU/gu8DI/zY/sJzgsc0SIpXh0Q4HxU+pdVk3fZOLCO6N
	haA4iPj/96LAQukNjklghsK+ep2B6G+vfHIaZQQtlJUWwk85j5Pg55gk8xN7NorX5DJ+qZGmld9
	Rk3V1dIBTYgyfSwsGl9n4w35neZG3FBFTf1XDguBRXBQH7nfTrhCheiGcvq9do0q9JrDxXg==
X-Gm-Gg: AZFdTZfcU3kZN3ZMOPvPaBMG4W3cYjsaIdy8Y14iQx3FGmT7sF7JIcE3fm+kHMrm00c
	N/6PVjBep5OUIi/65cV8GfAY/VVIHBULMVoCsNC1sReBd4wYckM98s0nc3MxWnAAUXviW8cFTnU
	Y4IZMkUmxKb7J1/0nK8wKqmf03jTgNEkRIbuwBKj1Ipmq1HFCDmHodyyTP9SUGlSTvTKOt0GKSp
	BV9GFVPzAz9eOKGIIorEKbbK5KopM+gDFWSD91bczIY7ej9CPQL0yxMY36VfjnJjTk8PMhHCZK8
	ClaXbV50XyrsmkZ4xcE3CfLbQiC96NRbSFfdZKK0PqfNR1G0NRO324UPzdJg+sRXSmmR5tL54re
	FVXJ62rA0A/8SNjfw+yIkqh2NjcoS4ltUEJCC3bx73gTZKwLz4UF/SvFO0BFxQJ9kqPp32Uo0+2
	3h+HmIFYgg9kQEtitt7QNvl7Et6p/Lj2zNXTQZ+ILGLjC9aW4/ekEW6TMLEcwcHDTJjUCkjJeuM
	LuQXJztAoxHmZyYyL5BArw/YQpbWXcsw0wU9S4=
X-Received: by 2002:ac8:5a47:0:b0:535:2314:6280 with SMTP id d75a77b69052e-55e990e16dcmr50600101cf.17.1797003461635;
        Fri, 11 Dec 2026 07:37:41 -0800 (PST)
X-Received: by 2002:ac8:5a47:0:b0:535:2314:6280 with SMTP id d75a77b69052e-55e990e16dcmr50599511cf.17.1797003460918;
        Fri, 11 Dec 2026 07:37:40 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d06564c1sm95410366b.3.2026.12.11.07.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:37:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v17 0/2] Support for block device NVMEM providers
Date: Fri, 11 Dec 2026 16:37:36 +0100
Message-Id: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMAYHGsC/33UzW6cMBDA8VeJOJdoZvydU94j6sHGMw1qdmmXB
 DWK9t1j7wUkr3tBAokfePyHr2Hly8zr8PTwNVx4m9d5OZcTdD8ehuk1nn/xOOdyYSAgC5r8mN6
 W6fcY1/G8nfg06qTAs085hjiUm/5cWOZ/N/HlZzl/ndf35fJ5e8CG9WqX2nCE0cZMip3BAPF5W
 dfHvx/xbVpOp8dyGKq40a4YcI1CRUmCjnM2qDR3FLUrFtp3UUXxZD2KgRiV6Sj6qIRG0UXRxiG
 xTUST7SjmoCA1iilKMAxl1CISoKPYg0Ltu9iiCFCZSZ6ytrmjuF1xgI3iiqKEPYFhgeg7ij8qq
 lF8XZGPrCjJpENvp8NBUdAooa7IUVDGo8tJOgrCzniwbXZQi2ETfKJoyvB6zp4vAprWqf2KL+F
 OTot3vQnjHjAitNuNtWDRkWLJD/7jqIND7ZCxNhysCJeIg1LUc/aIke5sOdaKVQQnWoS0nXqOO
 Trth4m1Y5U4JgIBCb1vCu3RaUPGWnL535isxRnGew1er9dv/j7zCtwEAAA=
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX0Dgdp2jLK5d4
 JAZCFc0i/tsO1xeRFcuvRrCqnvQUTAxUgITXO7jHeT2aKHoiCXyV7g6P0ttbJNtp2cC7ocnTaTO
 cFNIjpeN41Xtvi5XVNetSq0WcUOZ3srsQIw7GZH/x6DIDnLov2HetFEJEcpZ+26B7okqaqwyNgI
 VwMzgYVlRGthQ84FxeE3akOhkdOeC3PK/NxPAHXuzs9rRj/6a5P+WwFOk/RoQIxjtJcmkBF5wE/
 783GFx3Q/UemTjDKOJUXhjbHcXXpd6mJ5Tq92SAJGzwkk7rreHGCz5m8BWai+XlSmCfXifS75uo
 6qRhwYrMIRaP+p5705uJoJrG/xdOYvNQ9gf6JF6DMCFPaBxl5TgtP9obuw3BbRy/YYFGdxLGtlm
 gDh96NUnGIzv6LzB7ZrUoE3vJEFRQGseoGDR/jdzkc5K/wTBzxylV3Z1jjh4EjPGTtm83I1P0mG
 5gpk68+InAmnBTmItzA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c18c6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=VT4XjZGOAAAA:8 a=EUspDBNiAAAA:8 a=VRkJMNUitmP5O9H-TA4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-ORIG-GUID: lrO5VT3aXgmKrttzNFNvRF7DT9jw0d7W
X-Proofpoint-GUID: lrO5VT3aXgmKrttzNFNvRF7DT9jw0d7W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfXztnkbCY/8uIR
 ejx+Uo3Ow2++6EJA+QHUoHY6d1Ld3gWnCq62vWJ4jwe9WG2yRIG6UjasHYXc3d9BO71yh5UTft+
 xTC69Dy9HoIG3lSdNDNyYmn/N/PlBv0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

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
Changes in v17:
- block/partitions: refuse to resize a partition that provides NVMEM,
  the size of the NVMEM device is fixed when it is registered (sashiko)
- Rebase on next
- Link to v16: https://lore.kernel.org/r/20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com

Changes in v16:
- block/blk-nvmem: read with bdev_rw_virt() instead of through the page
  cache, which needs locks and a stable block size we cannot guarantee
  (sashiko)
- block/blk-nvmem: refuse a block device whose start or size is not
  aligned to its logical block size
- block/bdev: bdev_is_nvmem() becomes bdev_overlaps_nvmem(), an NVMEM on
  a partition now also blocks an exclusive claim on the disk (sashiko)
- block/bdev: test the overlap again after the get in bdev_open(), the
  partition table may have been rescanned in between (sashiko)
- block/blk-nvmem: refuse to register when the disk is already claimed
  exclusively (sashiko)
- block/genhd: register the whole disk NVMEM before bdev_add() instead of
  taking disk->open_mutex, which could deadlock add_disk() (sashiko)
- block/genhd, block/partitions: attach only the device tree node, not
  the firmware node, so that the layout device can claim it (sashiko)
- Link to v15: https://lore.kernel.org/r/20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com

Changes in v15:
- block/blk-nvmem: initialize the block size of the block device before
  reading through its page cache. A block device that was never opened
  still has the block size its inode was created with, which does not
  necessarily divide the size of the device, and the read of the last
  block failed with -EIO after running past the end of it (sashiko)
- block/genhd: unregister the NVMEM device of the whole disk once the
  disk is marked dead, instead of before the freeze. nvmem_unregister()
  could otherwise wait for a reader that is itself waiting for an
  unfreeze that only happens after disk->open_mutex is released (sashiko)
- block/bdev: test bd_nvmem under disk->open_mutex, the lock it is
  published under, rather than before claiming the block device, so that
  an exclusive opener cannot race the NVMEM registration. bd_nvmem is now
  only ever accessed under that mutex, so the READ_ONCE()/WRITE_ONCE()
  pairs are gone (sashiko)
- block/blk-nvmem: flag the firmware node of the block device as
  initialized without a driver while it provides NVMEM cells. The block
  device owns that node but never binds a driver to it, which left
  fw_devlink waiting for one on behalf of the cell consumers (sashiko)
- Link to v14: https://lore.kernel.org/r/20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com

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
 block/Kconfig             |  11 +++
 block/Makefile            |   1 +
 block/bdev.c              |  12 ++++
 block/blk-nvmem.c         | 175 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  24 +++++++
 block/genhd.c             |  13 +++-
 block/partitions/check.h  |   1 +
 block/partitions/core.c   |  29 +++++++-
 block/partitions/of.c     |   3 +
 include/linux/blk_types.h |   4 ++
 11 files changed, 268 insertions(+), 6 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20260428-block-as-nvmem-4b308e8bda9a

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

