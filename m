Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363872;
	b=so5HT1C8gGKTfzFTpIcpc1mH+QjfDk4jWb1/DV6qkVT1VwMkDrU7ee08BjFd9An1g36Y
	 H+34g9nvMf1HEUBqQcLVcobv7WE8YZIsnPoJuluyETmLLhG4XIi04MwiXpCSQJaQc3buM
	 pQ+2Z3dkl5GkxWcAQShClOUOsmcJs+rIQbAY49dcsAz4IEM84RJcOytEg1++GWAmWyO6f
	 n+dPxKZMSikMCiOI7AmG562oFPFRLGwjuXSN+js5rSsmoyslGfXiSVQBC+l6jwwQqST7o
	 3DtopWWOPeWmyG2HKis18XLlpQjuzxTnnTcf6HoUsWaNIwFQuw5vzR/Yo19ulD/69kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RmbmxhB87Q9YPe0bg2+pOjwpNZZz5XOzARAeuCXefTk=;
	b=HVlHjG8byTHv0OEVc3dAqCbCsZOHHSseXreCxyza1E53cmTT5f2N6f+4IHCqWNM4N0Pk
	 NfqaiGvc36GclCWFy2+q70CkvYOMdr7YqyBaecw7046R3DjQ6fEUZvBqGlo2YMo/MTskf
	 +MrKgJcJFb235XsHwAhOVbltynMU6o8FED2kuNFpcNVgWWc5eA/3UCogLKzRTvuCDTX7O
	 VcvEbsuoy4k8Bz1+7EmOlyb/2Z4vIsWT3lYqaNIlZTEa7uEGYTsOyegF77vq0tFF/3Rg0
	 Uq0UWILDzNmJvep6ZOY4V0mUYaaNvusXsaGajWJKiInFSsh2h+9o7+9I69Qo2T8OScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edM9m5sz;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C2E606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edM9m5sz
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so2030574b3a.2
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 01:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363871; x=1798968671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RmbmxhB87Q9YPe0bg2+pOjwpNZZz5XOzARAeuCXefTk=;
        b=edM9m5szTFE0S1OniV3vrKbkxSnWmgNzR0TO5Du/8onSFLrV0io9c0GTZ7r/9ygiEl
         GP1Bb1bsJzsVLeavUOGDLUetc1cYIQ3DT/xnv4GpsnHcwJwwrp05bWUTFDu9VvNmZjNq
         kHA7R/B51q3Wtdv2i8gyENR2GlcDThIYBUWxPZVuClLiHRDqenxPclrWdR9QnN/f2+G3
         VHHuD2NDUKV0EsqtQhgYftNXNaloK5M8SR++E7MQqZoZ8dtuR5cqtrL37bU229jkAlrS
         hfuZXKipCmeuayaiQ41oXP0c7SNQB3+75ffw3jTzvm5Iqk3y1ADRZss40xFBNHxvrRIS
         aFaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363871; x=1798968671;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RmbmxhB87Q9YPe0bg2+pOjwpNZZz5XOzARAeuCXefTk=;
        b=rYnscANI9ajZYLizHfirD1do81aGwL9Gf9zqzC6E8E+nIRoiGIvKV6xaBCEwiyvEQN
         99fu55YL4rdHFUX1hEyo0ddm/6ZnsIHiXdWtDupUMs83V+6LwXXtRpHVoqoCgH0ndw27
         fzi9L8YRIBMIwGRUwhaUUrcP2o4j+dgwPzRcw7jbg3RY16TXLEXG/cidYeUQUdV1P49O
         Zy+vQ7KAwF3yA5mJJljc10cnJZt/VMbExprjD7dfNrroJMkXFxHYHb4DAaviU4WL9I2P
         3UwnMDzTNLxc7qybpqbkNcNFHil/7DvhatC4loGuarePHx1c1kFdHTT3ME7mZqIDxMmF
         3wZA==
X-Gm-Message-State: AB4q+uFgPW4H1x+yew3FqRLRk2VFCxd20sixfsv6ueCySK61C6yhozj4
	ztVWtQr3nIupG70+85Gvk4/YCQCz40pEdVHyHnNXh13H+6OpdstGxRq5
X-Gm-Gg: AZFdTZd8k84jqXbo5lJC+7pUmiqnjnpX2mL3+EDo5kUuHa6pKcdAxl/e9MqKwO1Elxh
	hLQZj1Dt9uPx3uGBvz1/N8VTNDKkLIO+9aPmziRotUQXFHfXljS78m2jyeZllFssy7J3qBBFGQ2
	Iy+bgKlfhM4wfnI5ytnt7RkJ/WALf7Yr5HNArAMcpvcbNXcqwFxq0SwLABYPzNXtR4qdA41Z/Tk
	/NE7+PZEulo5E73RrbP3yZeJt1P+ymELLtMD3+3qok1SSRzoTwTh2LOVq9v/KDrS3ilxc1RDZUz
	HcMgacUd1EkY57ussBZqD+3r83GO1IXeMM5F5FFr0sc7g+SdftuPr31RCsoOor1XFesSg+gHEFA
	4umAYV1AA+by76a1Ww1yw4qbb0X2ayegPWhfW76lwy1eBJJ6qzPLKl56T9X8uO4VNaHdPcO8tUk
	feXpqeb6SDpkRoAQ/VuMC4kI3VYwgTJSG6wYQsqMQ4tED/b3OGfZSWiyGRjez9NGlg2IU8sV48h
	LT40l0x7Tg0ipqxjA5lwVzVjqF4qFS3IgVRDdCgW5Q8Eq5neDrEBU8CEP2RSERsMTUAfH4Li1RW
	R4tRFayV0ibrJPxVq2v+72fs3JjJ1aHVuABblMiEzS56zs5WvQXNSm23bg==
X-Received: by 2002:a17:90b:3f46:b0:3bc:876c:900d with SMTP id 98e67ed59e1d1-3bc876c909cmr254117a91.52.1798363871085;
        Sun, 27 Dec 2026 01:31:11 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm40780202a91.16.2026.12.27.01.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:31:10 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+67f1c9765dc89db0c95a@syzkaller.appspotmail.com
Subject: [PATCH] wifi: cfg80211: handle NULL netdev in NETDEV_ASSIGN
 tracepoint
Date: Sun, 27 Dec 2026 17:30:56 +0800
Message-ID: <179836385615.17524.3116646410491516630@gmail.com>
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

Commit 9c4f83092775 ("wifi: cfg80211: pass net_device to
.set_monitor_channel") added a net_device parameter and NETDEV_ASSIGN
to TRACE_EVENT(rdev_set_monitor_channel).

However, nl80211_set_wiphy() calls __nl80211_set_channel() with a NULL
net_device when configuring a monitor channel by wiphy index only,
leading to cfg80211_set_monitor_channel() invoking
trace_rdev_set_monitor_channel() with netdev == NULL. NETDEV_ASSIGN
unconditionally dereferences netdev->name and netdev->ifindex, causing
a NULL-pointer dereference whenever the tracepoint is enabled.

Guard NETDEV_ASSIGN with !IS_ERR_OR_NULL(netdev), matching WDEV_ASSIGN,
and clear name and ifindex otherwise.

Fixes: 9c4f83092775 ("wifi: cfg80211: pass net_device to .set_monitor_channel")
Reported-by: syzbot+67f1c9765dc89db0c95a@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/05ddf2a3-695e-4a13-8959-83ef0e0502b4@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the NULL-pointer dereference in QEMU x86_64 with
mac80211_hwsim and tracefs enabled using the syzbot C reproducer,
writing the fix and changelog, and verifying the patch before and
after the change.

 net/wireless/trace.h | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 31000ffeb..46b838246 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -39,10 +39,15 @@
 
 #define NETDEV_ENTRY	__array(char, name, IFNAMSIZ) \
 			__field(int, ifindex)
-#define NETDEV_ASSIGN					       \
-	do {						       \
-		memcpy(__entry->name, netdev->name, IFNAMSIZ); \
-		(__entry->ifindex) = (netdev->ifindex);	       \
+#define NETDEV_ASSIGN						\
+	do {							\
+		if (!IS_ERR_OR_NULL(netdev)) {			\
+			memcpy(__entry->name, netdev->name, IFNAMSIZ); \
+			(__entry->ifindex) = (netdev->ifindex);	\
+		} else {					\
+			memset(__entry->name, 0, IFNAMSIZ);	\
+			(__entry->ifindex) = 0;			\
+		}						\
 	} while (0)
 #define NETDEV_PR_FMT	"netdev:%s(%d)"
 #define NETDEV_PR_ARG	__entry->name, __entry->ifindex

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

