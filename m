Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031832;
	b=3IAkRTaeMtABRq3EdjyrIteL/0AdhGZPOClUlT/pYqOAOvznlZRx5PMul2b0C8AQriFZ
	 4K2wdv0tOmu+fi/APPmbtObpGzKpvWWb45JRvknHGeH179Pvlqp7hq6UF3VIeBYiGTrXu
	 K1Ti7M3JBvLrgoVOnkZKSeV0NWwKBtyfK+lkRUGd0NZ+sDj+Z5FCOz+qd8lhFMBIDroV8
	 /R+tzaJ72T0ryXGQTCwF7nsS4n0/2+6GMLRFQPENAefgfXdg799Fl4R5o8DdzK4IFFIok
	 mPA/z+WiQmH8wIqm7/o8sNzIGTrWYthRhEifBvzbCqwT6Ze3f3Q0jkcasngKkmGxnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pgC6YB/DsSLYfAPB7hClZjSf9gfZc/KXlTIwZppgE6g=;
	b=Erzxq55O9bBVzh78/cgUe/67tQpIx/QbB71UJu623+LhbduKi3MkwlLa4lFUwVMChDwa
	 2DC1bUisjL6VcPr3GVLzXSQx0df6Ah7zLBlT+ZBYcofm2k2HQ0XmlCzQwETB7iOpzqK1K
	 ZpX0aZmFakhW6F5mS+hasfQLGgCxf1cKt8B4IizWfFGL1xx2lPo4hVGvpfXhIzgPu77cT
	 3suOlY7eGi4R1poTD2fYSixnS3zYtNIEncj5QDazx99OQCGZzyf0IfP7xzqemIJAP4sZT
	 IQeq9guxLteyp2trGCLbJbuv5QV4i6OWdxZloU+Xfg9jeSl/ONcgQNpcDW/F0sOQT5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSjTsXEx;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39324606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39324606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSjTsXEx
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f037bc348dso80354985ad.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031831; x=1796636631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pgC6YB/DsSLYfAPB7hClZjSf9gfZc/KXlTIwZppgE6g=;
        b=pSjTsXExELngu+P1dvCwrNIJqRkg0iphe/gChBHHCG01uJFMRxlvDcAchyMb9ThdyS
         kAppyLVPMmD1AbXsultUgvx4zXx8JmrU1/eoDgITPEXTT4nNFv5lbHh0RRQlZozBwxU1
         DgEy/Vn47swzpVXDgM64T9tPPJOVcfiPVNu7X5F62EppB7e3iliFvca1nGAyk/K26lqT
         7A4CSkSLDrnoTVwYh7WYKuA25SNA7TzQPQgymHj9GAAP5OKayHKYtJ/VQOFea+OYvik0
         Y39dBCrXeXReBht9M92S3nBZbnuJB4xE5d5+KHmWJtc0gAPteeqeXCm79TJfmXQoxcK0
         tdsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031831; x=1796636631;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pgC6YB/DsSLYfAPB7hClZjSf9gfZc/KXlTIwZppgE6g=;
        b=IuBlk//HgZztvaRGId0QsOXgcna3voFPBisaghtTU6vlQD7GusHtFhdOrOtdmrdyFZ
         subdwxn7XZINuJQWjE1QwF0C4Kw3mc9xIdra2Jth3oZ4pHK6WLH3MNxKhjL4COOqRsOu
         CKjMGTbrtMcxNntSdgez7lRkrLxXcbMK3iWDhAri+NK4BCZCP7LVJOSwX61hJDOS78nL
         eGXYNJKMXtX6UJPh1tRa9TnHWNqYp8RdzB/x5A8lqz//anSW8f4feCOoDvctEEInzvIc
         OHY3j2zD6iwdXwYdYCJSBmdfSWpNMMneBdOSmG7kniSBGEaRp4nWWB8Zabos39qZBujD
         tKIA==
X-Gm-Message-State: APuU4Z8ufsGepYC9PFJUCOqG8v+evrBnkFwlu4v9vfylM0RG9z3M22sz
	qwoTEKLsHG66AlnG4yCxE+HVBnRNzVqTiuTYetj+R0kNzVhFpciPo0EW4Zu97682+us=
X-Gm-Gg: AZFdTZd0J2uqvNE3uTAHPY4W6cJ10Q8jF6ZC7CHLOpjYe22VzZlZH7SwrOhG2vBZ0oF
	oT27Pj89RU4b/vCCyz5z3nfBh8xRZE3FRsJnHSvVAfBAMj7IPFq/V/Prnhatft338dDhWC2E3Ey
	CVTCBDo3cyil8ZABiBsTR+HHhwl4xsuyHfi4nkP7k4AJzoXKLbtMHwikFvqoqSAO97q91hxwS9m
	gdIrCthI9aT0jIGKIeqrWznMrxSriGtm2O4JI80dtxFVIpZBssS/0BClg3SAMqzCNzk8S14fqZt
	mqmVS4ZBe75W8NluOaD+8p5tGo/fWANpQWGx5kFOkvKMukxJ9EixqjSrxGyAaMpb1H6wTVEuFsK
	ZiukGQEU7xVG85GfLiobt5b5AbPOj2kuwXn/qjYaVVMvb6kfANJpBbcdExtoXXQZswpSci7tJqB
	b7gyrENXogPBi+I2E9nz4DwMcGhY0971dUCFr96b5EjXSMV8LmvZBOGWJNvFTMMT0vGVY1AtyMo
	NNnDwYc2qH8gewijDNxwggtKJijGynq3460gNnxmBaLGKMXSc9k22UQ9ZGH8dGBppnJTJZcH0IF
	9VBLoiwtTiWfhZS6WO5Xk7goCLUOkvEhr8I=
X-Received: by 2002:a17:902:ec8b:b0:2ef:f4c2:d65f with SMTP id d9443c01a7336-2f03f248b82mr308836145ad.33.1796031831389;
        Mon, 30 Nov 2026 01:43:51 -0800 (PST)
Received: from [192.168.45.62] ([218.48.198.193])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe9e36f9sm62194805ad.55.2026.11.30.01.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:43:51 -0800 (PST)
From: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH wireless v2] wifi: cfg80211: restore all moved interfaces on netns errors
Date: Mon, 30 Nov 2026 18:43:35 +0900
Message-ID: <179603181557.69273.7342032883182787609.c25-v2@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Moving a netdev to another namespace unregisters and re-registers
its wireless_dev at the head of wdev_list. When a later move or
wiphy rename fails, the reverse undo walk restores its first entry,
which is again reinserted at the head. The walk then reaches the list
head and skips other interfaces that were already moved. The wiphy may
remain in the old namespace while those interfaces remain in the new
one.

Keep the failed entry as the undo boundary and walk forward with a
cached next pointer. This restores each successful move once despite
notifier-driven list changes and leaves the failed and unvisited
entries alone.

Fixes: 463d01832385 ("cfg80211: make aware of net namespaces")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
---
Changes in v2:
- Resend the unchanged patch with 7bit transfer encoding after the v1
  diff arrived with wrapped hunk headers and damaged context whitespace.

On arm64 QEMU/KVM with mac80211_hwsim and an injected -ENOMEM at an
interface move or wiphy rename boundary, the original 7.4-rc5
kernel failed rollback in five of eleven completed cases. The
changed kernel restored all moved interfaces in all eleven. A
hook-free image passed four normal movement and teardown cases.
These runs used down virtual interfaces; real allocation failures
and physical Wi-Fi devices were not tested.

 net/wireless/core.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index 4e39db0c595c..cba215215862 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -168,7 +168,7 @@ static int __cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
 				   struct net *net, bool force)
 {
 	struct net *old_net = wiphy_net(&rdev->wiphy);
-	struct wireless_dev *wdev, *tmp;
+	struct wireless_dev *wdev, *tmp, *stop;
 	int err = 0;
 
 	/* make the whole switch atomic for cfg80211_mutex holders, e.g. dumps */
@@ -218,16 +218,20 @@ static int __cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
 	if (!err || force)
 		return err;
 
-	/* set to the last one to undo all of them */
+	/* use the list head as the undo boundary */
 	wdev = list_entry(&rdev->wiphy.wdev_list, typeof(*wdev), list);
 undo:
 	/*
-	 * Move back everything, if this fails again (allocation failures)
-	 * then things get stuck in different network namespaces.
+	 * Move back previously moved interfaces. Moving a netdev reinserts
+	 * its wdev at the list head, so cache the next entry before moving it.
+	 * If undo fails, interfaces may remain in different namespaces.
 	 */
-	list_for_each_entry_continue_reverse(wdev, &rdev->wiphy.wdev_list,
-					     list)
+	stop = wdev;
+	list_for_each_entry_safe(wdev, tmp, &rdev->wiphy.wdev_list, list) {
+		if (wdev == stop)
+			break;
 		WARN_ON(cfg80211_switch_wdev_netns(wdev, old_net));
+	}
 
 	return err;
 }
-- 
2.55.0

