Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984575;
	b=VPsJZH9OzXrQ+1cQrEUE/AcK29IZ05INbFNpWmvWO8dlH9PXADrR8P5IZ/JZiFCEyRL6
	 w33EkPrwuUJgkU4LuR6f9jFnmiUM2bs3oYbNPC8S7AawWdq8jvNfhradQao3BK7gCVY/O
	 vn4mnhUlt9EcGiU3IqW7P1Q/m8tE5JWcrlT27iVIGDiZv6snSZGkg1ilcNouaqlfoE+vw
	 KH3Kq9LmANe4SVo+LJNaquqEQ6p3jnrzdtWTNMAWm793GN32AypTsgAoMcDzsvm9Ezc8E
	 yeyC3ygyRL0x34eZIF/3VlaV5gHxZzFj7TQEE7vnCmSXjT4oInDxVI/Bz7FJTgwAqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=I817uL6qIvmTKwalMcd/w2XY88SwKaDUbNwn10LornA=;
	b=QWXMc3oED3urriwD8N8spsIn0b4G2lA+70Grm/yqP03z2vfy9V4zFC4VuUTYMh25JVoZ
	 /e0Av91MeyDSqsL7rpZdjwGca6fClNdatz7xLRRpmUjr7B7KsLeuz/f9USSOHaNAC38Jb
	 Bv4O4DY0EsGLV1+LIWxvgk+r/l086Cc9ZregIPMd1o3UZ1hxjR0QBMacPCH7VDaIYdXka
	 uiaQEWAeThGzug69a8VLr0NzHKIQUgf84wuq1/EY+REU868Al1zUEllg+vR0rEP3Wheua
	 2O/DlU27zp9FSdZTTOjdiuUywNY6QiTh44lqRoFVS9oir+qJKsCS6qHjTlWHAxYr3ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=GmTUloFO;
	arc=none smtp.remote-ip=212.77.101.10
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE6B606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 10:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=GmTUloFO
Received: (wp-smtpd smtp.wp.pl 4777 invoked from network); 11 Dec 2026 11:22:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796984570; bh=I817uL6qIvmTKwalMcd/w2XY88SwKaDUbNwn10LornA=;
          h=From:To:Cc:Subject;
          b=GmTUloFOr8ueLSDZ2W6u/Wel39KZoqqKpkynDeYtC/l0zcrWEjlsIGRDXjAdFpwz2
           8GF720t05Yx7ajaf75rv40J6jIhKhPPaA92VHY51Ebg+CmL4Dj1D1fEJkIjiGYLlfS
           /EsTVvHSn9gk5ggaV3ITqqoB4sl4bVbDFN7uobXpecGWs7FsMPTpDarvTre/NDkNKc
           EhcV3gtY++I6sRf22mzMnItDsnlEHZ9j5JL0MyKpZzj5ZtIn23hdd1YxFrh6ybn587
           fsv6FukrnivD3TJq6jQ1G0zcTI5mUx6lOgRNUjDKQMKBXM/UQiL99/yqUPpp9Kbq+Z
           So2Effp8c5yyg==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <damon.chen@realtek.com>; 11 Dec 2026 11:22:50 +0100
Date: Fri, 11 Dec 2026 11:22:49 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: Kuan-Chung Chen <damon.chen@realtek.com>
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless-next] wifi: mac80211: initialize last_seq_ctrl
 for non-QoS entry
Message-ID: <axvO-USTfLlP9KD8@wp.pl>
References: <20261211081905.45576-1-damon.chen@realtek.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211081905.45576-1-damon.chen@realtek.com>
X-WP-MailID: 780eeb237eb9e7dc25a888567c0fad46
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [gfOE]                               

On Fri, Dec 11, 2026 at 04:19:05PM +0800, Kuan-Chung Chen wrote:
> last_seq_ctrl has IEEE80211_NUM_TIDS + 1 entries, the last one is used
> for non-QoS frame, but __sta_info_alloc() only initializes the first
> IEEE80211_NUM_TIDS entries. As a result, a new station's first non-QoS
> frame with seq_ctrl 0 and retry bit set is wrongly dropped as a
> duplicate.
> 
> Initialize all entries of last_seq_ctrl in __sta_info_alloc().
> 
> Fixes: 9e26297a5645 ("mac80211: simplify RX PN/IV handling")
> Signed-off-by: Kuan-Chung Chen <damon.chen@realtek.com>
Reviewed-by: Stanislaw Gruszka <stf_xl@wp.pl>

I would queue this to -wirless as good fix.

Regards
Stanislaw

> ---
>  net/mac80211/sta_info.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
> index 5c95ffee257d..bc885899536f 100644
> --- a/net/mac80211/sta_info.c
> +++ b/net/mac80211/sta_info.c
> @@ -738,7 +738,7 @@ __sta_info_alloc(struct ieee80211_sub_if_data *sdata,
>  		sta->airtime[i].aql_limit_high = local->aql_txq_limit_high[i];
>  	}
>  
> -	for (i = 0; i < IEEE80211_NUM_TIDS; i++)
> +	for (i = 0; i < IEEE80211_NUM_TIDS + 1; i++)
>  		sta->last_seq_ctrl[i] = cpu_to_le16(USHRT_MAX);
>  	for (i = 0; i < NUM_NL80211_BANDS; i++) {
> -- 
> 2.34.1
> 
