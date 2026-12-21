Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844895;
	b=hq/5m3qjagngZYBHxjTyCJrbqFTKWuaC/BceeVHyj+dck3UBKWLoeiMQFCmmzBmiwdfu
	 u1QSjWnzfDA2UvK9GyCvEX9+Z904TthfmLPjpvSckUH5QZqCJRj+TxI5HTWKX0grUXMPC
	 JCF3fkDy2maywB73Ve+4PTDlXoNxqtCPAHaps6Zf47c60n+vnagpUP8PEhr6+1qxktbSE
	 xy4ybdst740uubPFotpZehsrBgrlIV0nB5VhUfFBZPJRbqYKKSsxDC2xt0R7cstQjWi2F
	 vxB3JEtolm1nJlFfn7qkG7n8ZtvsBa2YWOwDrsELF8YL/bYlof8OgBTQN8MDCY3saYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844895;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRCs0UeKrWEVHUG5LHVagNqGo5RIcbLt3qH1b54EVTM=;
	b=PB4MM9JBHpCsdoN8WvxElb6tcCnWvn82fBihi5Mm4zEoTUrNl8WMVPZOzEZ6OGSW0jPL
	 IqdCTBOlPu2phOLehmV+MaILWd6BPAJmuF3AJ17NPZw/NEMDMlALRRaeM+JR42xCe1BWv
	 DvVMmr0zMKkNXH13GwgsFLVZ4E0a/rSG5xmEDegaHdLT0JwoqrfKRKfa89XEAGqQxklQw
	 DIa/zn2pv1rY+7WV2ZrveJg/kXMoRq2uKCcx2QSM2UjF3WLY5Ykf4556gXBJawlD/27fA
	 gA6+orVNX8wmkdu3kzfwfXDn4EsiBwXnlWUueuefSjif0JBJtgjzHmNxY/X/q4g1FpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gogntsS9;
	arc=none smtp.remote-ip=91.218.175.142
Received: from mta0.migadu.com (out-142.mta0.migadu.com [91.218.175.142])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E22F606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E22F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gogntsS9
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Zk7Fo/10QhAflvGA98OtlcNM70XwPgLuJtAjVim1DXA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797844892; v=1; x=1798449692;
 b=gogntsS9HBatFBdQLWSp2zcDm8Vo4RVOm2GeJU1L12loBU0sgy98WhWKMuPi/tRd8ZsueCUx
 EdvfUJ5A0bSScjXroWt5ZZM2xMNYH+JbwkS7VBzfqW9VORBL+k1IYjWyhdEiLtL68AW0QX5JgpK
 yk+siTogcHD8ZWDWsfTr8Z3E=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6194c8d98593a0fe;
	Mon, 21 Dec 2026 09:21:32 +0000
X-Mizu-Trace-ID: 6194c8d98593a0fe
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Jeremy Fareau <jeremy.fareau@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Mon, 21 Dec 2026 10:21:30 +0100
Message-ID: <20261221092130.278246-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221064618.29704-1-jeremy.fareau@gmail.com>
References: <20261221064618.29704-1-jeremy.fareau@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jeremy,

Thanks for the new version. One comment below.

On Mon, 21 Dec 2026 08:46:18 +0200, Jeremy Fareau
<jeremy.fareau@gmail.com> wrote:

> diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
> index 0349fc5bc5cd..814026bf9926 100644
> --- a/drivers/net/wireless/realtek/rtw88/mac80211.c
> +++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
> @@ -110,6 +110,19 @@ static int rtw_ops_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)

[ ... ]

> +	if (changed & IEEE80211_CONF_CHANGE_MONITOR &&
> +	    test_bit(RTW_FLAG_POWERON, rtwdev->flags)) {
> +		if (hw->conf.flags & IEEE80211_CONF_MONITOR)
> +			rtw_write16(rtwdev, REG_RXFLTMAP1, 0xffff);
> +		else
> +			rtw_write16(rtwdev, REG_RXFLTMAP1, rtwdev->hal.rxfltmap1);
> +	}

What happens if the user brings up the first monitor interface without
the control flag? mac80211 calls configure_filter() with FIF_CONTROL clear,
but then calls config() with IEEE80211_CONF_MONITOR set. On an 8812AU
this changes the filter from 0x0400 to 0xffff and the user starts
receiving control frames even though they haven't requested them.

I think the same applies to your question about two monitor interfaces.
Once the last monitor requesting control frames goes away, we should
restore the normal filter.

Maybe we could remember the FIF_CONTROL state from configure_filter()
in a flag as discussed for v1, and use that when restoring the register
after power on.

https://lore.kernel.org/linux-wireless/DM216XAEDYAN.IZDPPZ4YWPLG@linux.dev/

Best regards,
Luka Gejak
