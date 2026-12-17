Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477643;
	b=vnFN0Yr+WOwR5b5SHiUmMCKCWQ6KEsOBGl7dgx/gbWt8QNxwjzS253g3jPdnFslzyQfp
	 XHUPID3Wr+iizPcfdrx56AunXjJt5/0egEwiy2y5AfdGedJskNhDs5JSWIc/So8AD96g+
	 HE8aQSkC8Fm53vTITDnlOt8P4hU7zZ5q5bMPCGhrncYJa5q8CstXGmsWWey/7S8x4lpQf
	 MzvtmKXnh3agrGLqnfpdY4yCCt9MwakYyYs1DfIjBCUDyQAD93CdLLQh2W0uKw9U2vGbh
	 xKrZoWiqO7g6gEadKINJDwUTNSsqjMvYtTli8GiCqC1VrNi5fyr1YGwI2JdxXq6ri4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477643;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Date:Message-Id:Content-Type:
	 Content-Transfer-Encoding:X-Original-From:References:To:Subject:
	 Mime-Version:X-Lms-Return-Path:Received:In-Reply-To;
	bh=qmcv1Nzx8DOOr1e6OR2nWrE4ZG6JVZfHEIEqoCAWDCM=;
	b=k6lmoSURgJwLpmYSe1mgFM2mXyPIhZZMzGt+8ikoy369Xvfvy7jaSgMyE8vfWBXxd9jc
	 pdzERttdQP64jJPIDtNvAn5ubFFi8p9bOpCj+Iln4h6wCzAP2w9lIWxNrQV0Qg3yUHsqX
	 Pm4VuAYbsQSRhrWFK+8nEcTcdwftFwA7VyThBFML47iPCSsFApEcogNl7euV1e13HDbSn
	 DP3wtQoCnaYb5A/AYoCUwK1IiM0wRE9p8LourzfqtTPCzDIuqt6TMzb2musqQPL99fKS4
	 4KAO0vSwfhs/e/VdOKnJC3FE3DoaQen0qR0XQgwwiG4I2M1MWtdgNo7xYQL0KNAHdFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bedmex.com;
	spf=none smtp.mailfrom=bedmex.com;
	dkim=pass header.d=bedmex-com.20200927.dkim.feishu.cn header.i=@bedmex-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=Jz9+hO28;
	arc=none smtp.remote-ip=209.127.231.51
Received: from va-2-51.ptr.blmpb.com (va-2-51.ptr.blmpb.com [209.127.231.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3470606A338
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3470606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bedmex.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bedmex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bedmex-com.20200927.dkim.feishu.cn header.i=@bedmex-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=Jz9+hO28
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=bedmex-com.20200927.dkim.feishu.cn; t=1797477638;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=qmcv1Nzx8DOOr1e6OR2nWrE4ZG6JVZfHEIEqoCAWDCM=;
 b=Jz9+hO28Y4SwMOWZtJEd9gKw+uixNgRhEroPx51SpBMReTq5Zvqx/wyJNV9z33ozNsorTh
 g9J/xzCw3KjuGE4KR6q5qHbdnfxt1iDZ0WBQpRbwPhxviQ0WSJoRtYxCWLwWHwK4IgM84z
 nAiwyEfxty6aOW6zo4c4pPstKDt/cQh0WjVjVAmjdKMcDnWk0vgB+pB1rci7/WxNx0tK4+
 C8vUBxS23TyaWEKD0TGkRwNsEcwoahmLk6fDyzr1fpV8KTmLNOjZcBcBWD03zuhm/7BbZm
 QJDVZh3rk86KdQGK/IFjv8/myXyhnE5KyutDB+0sr8Z7/XhPy9+I/Yp99sPqQA==
Cc: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>, 
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <zhirunliu@aicsemi.com>, 
	<dijiaxu@aicsemi.com>, <chunqiuliu@aicsemi.com>, <zilinwang@aicsemi.com>, 
	<cindywang@aicsemi.com>, <liheng.wei@bedmex.com>, 
	<yanli.yang@bedmex.com>
From: "Yanli Yang" <yanli.yang@bedmex.com>
Date: Thu, 17 Dec 2026 11:19:35 +0800
Message-Id: <6aa3bcf088f409c6d9f35dade3205d0bd62419df.1797474519.git.yanli.yang@bedmex.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-From: Yanli Yang <yanli.yang@bedmex.com>
References: <cover.1797474519.git.yanli.yang@bedmex.com>
To: <linux-wireless@vger.kernel.org>
Subject: [PATCH wireless-next v6 1/3] dt-bindings: net: wireless: Add AIC8800D80 SDIO Wi-Fi
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b235503+3efc25+vger.kernel.org+yanli.yang@bedmex.com>
Received: from [127.0.1.1] ([36.141.79.164]) by smtp.feishu.cn with ESMTPS; Thu, 17 Dec 2026 11:20:34 +0800
In-Reply-To: <cover.1797474519.git.yanli.yang@bedmex.com>

From: Zhirun Liu <zhirunliu@aicsemi.com>

Document SDIO function 1 of the AIC8800D80 and AIC8800D80N Wi-Fi
controllers and add the aicsemi vendor prefix.

Describe the shared compatible and function number. Chip selection is
performed using SDIO vendor and device IDs; the supplies and enable
sequencing belong to the MMC host through vmmc-supply and mmc-pwrseq.

Limit the binding to the properties described here. Out-of-band wake
interrupts and device-wakeup GPIOs are not described by this binding.

Signed-off-by: Chunqiu Liu <chunqiuliu@aicsemi.com>
Signed-off-by: Zhirun Liu <zhirunliu@aicsemi.com>
Signed-off-by: Yanli Yang <yanli.yang@bedmex.com>
---
 .../net/wireless/aicsemi,aic8800d80-fmac.yaml | 50 +++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml b/Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml
new file mode 100644
index 000000000000..e6c4039ac29d
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml
@@ -0,0 +1,50 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/aicsemi,aic8800d80-fmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: AICSemi AIC8800D80 and AIC8800D80N SDIO Wi-Fi
+
+maintainers:
+  - Zhirun Liu <zhirunliu@aicsemi.com>
+  - Dijia Xu <dijiaxu@aicsemi.com>
+  - Chunqiu Liu <chunqiuliu@aicsemi.com>
+
+description:
+  The AIC8800D80 and AIC8800D80N are Wi-Fi and Bluetooth combo chips.
+  Wi-Fi is attached over SDIO and the chip variant is identified through
+  the SDIO vendor and device IDs. Both chips use the aicsemi,aic8800d80-fmac
+  compatible and the same device tree properties defined here.
+  The node describes SDIO function 1 and is a child of the MMC host
+  controller node. The chip supply and enable line are described on the
+  MMC host controller through vmmc-supply and mmc-pwrseq.
+
+allOf:
+  - $ref: ieee80211.yaml#
+
+properties:
+  compatible:
+    const: aicsemi,aic8800d80-fmac
+
+  reg:
+    description: SDIO function number of the Wi-Fi function
+    const: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "aicsemi,aic8800d80-fmac";
+            reg = <1>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..0248e8e5f7e4 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -76,6 +76,8 @@ patternProperties:
     description: Aeroflex Gaisler AB
   "^aesop,.*":
     description: AESOP Embedded Forum
+  "^aicsemi,.*":
+    description: AIC Semiconductor Co., Ltd.
   "^airoha,.*":
     description: Airoha
   "^al,.*":
