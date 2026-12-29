Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522396;
	b=h+vkoNRIE0HqWoev3dPP0oiW8EPbpNXgaNKEPsnQxyGcGjNVlvFL5E5UN4NhzleMloIh
	 P10uv5JCh63x1Z9HGiZ5ZFIjlncP3uwo54qqKgcsQGWONGw8sSc12KUVwo8/8RtgNjoMC
	 G+4R3cTShjtV9k5JHEg4dQWxfiuEVwG71VrvG5aZG7GoZR1pGidg1d5yFadlbu0jGfk7r
	 LjU6RKjxsqKUDyGgWFnmpgBEzaB6hWInIk0cLwAlKO+5HGOa5wqAcsPVeSKbrC+5sLwuX
	 usW3q7pWsj8kctpxdE3C5GamUWy+HuXwFRLcK9T674VWNCKL0Jh8XBfET208KKOf9Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522396;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sN77ozD3oJWCKr/YS06aEDLkK0dAVD4jIoBrBkkDTyk=;
	b=2nNeGPgAKz/mIei3No6NJEJKH1VQAwZln5hgMeQ2ogU5C/YYJ5lRZcVbUr0k+KatNM5D
	 v2g2+bg+Sk8jZBQNZZzkjuTw324Z14BSyEyRf6kGT2vbvVv7za1G9yuYB6Ean3iPLD8GH
	 oJNZ7p90Q5B7VHZ2J9a6Tgok+evTA7sEcO+nbwXBJhyi3W/CKFxJpzB46gFgK8tENhWxh
	 mli/nb/v128fHN1dW/tDAtxaj7zpj+++qYfppxhNnha1k857erxLPSPLho80djO9OENEm
	 dOHu6RR0FBgP+6reHS+ZxBQ08W7S0KTCH9gJejBDrSqeTm28hEOIyZKxj5cZOrbqTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dyxExfqY;
	arc=none smtp.remote-ip=91.218.175.138
Received: from out-138.mta0.migadu.com (out-138.mta0.migadu.com [91.218.175.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D15606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 05:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D15606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dyxExfqY
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EsyeGJblA0cNCEMwJ1fiwCa8p6M7Y6Ahx4xCDvYniJw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798522393; v=1; x=1799127193;
 b=dyxExfqYV37qYYDUy5DFTX752jHl4IG0EJR+LFQeTxVuvyr8S9WQE8RoSP7A6Ts94Vt2aDEC
 t9lcSs5PdbJOqFSQDXeg97fNCe7moF/z5ds6dbFWJ5gqS3NyqQY/U9owX0Ck5DKVV2Roa3ZI3/3
 IfMGEeq2AZ7THI6qaZ6aOmdQ=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0fbce1996ecf9695;
	Tue, 29 Dec 2026 05:33:12 +0000
X-Mizu-Trace-ID: 0fbce1996ecf9695
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 06:33:11 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>, Jeremy Fareau <jeremy.fareau@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: =?US-ASCII?Q?RE=3A_=5BPATCH_rtw-next_v4=5D_wifi=3A_rtw88=3A_restore_the_?=
 =?US-ASCII?Q?control_frame_filter_after_restart_in_monitor_mode?=
In-Reply-To: <560b532c4d8b4dd2b92ae91ef693431f@realtek.com>
References: <20261228122027.110673-1-jeremy.fareau@gmail.com> <560b532c4d8b4dd2b92ae91ef693431f@realtek.com>
Message-ID: <6A346E93-5154-4A66-9F26-7DF3F1863C85@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 29, 2026 2:30:21 AM GMT+01:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:
>Jeremy Fareau <jeremy.fareau@gmail.com> wrote:
>> In monitor mode, after an interface down/up cycle, the card does not
>> receive any control frame anymore: no RTS, no CTS and no ACK.
>> 
>> This happens because REG_RXFLTMAP1, the register that filters these
>> frames, is reset to the chip default when the chip is powered back on.
>> mac80211 does not call configure_filter() again, because from its point
>> of view nothing has changed.
>> 
>> Remember in configure_filter() whether control frames were requested.
>> Write REG_RXFLTMAP1 when monitor mode is enabled and control frames
>> were requested, to let all control frames through, and set it back to
>> the normal value otherwise.
>> 
>> Tested on an RTL8814AU and an RTL8812AU: after a down/up cycle, both
>> cards receive control frames again.
>> 
>> Fixes: ed51a86b787f ("wifi: rtw88: Enable receiving control frames in
>monitor mode")
>> Cc: stable@vger.kernel.org # 7.3.x: a8429ce158ef: wifi: rtw88: restore
>channel when leaving idle in
>> monitor mode
>> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
>> Signed-off-by: Jeremy Fareau <jeremy.fareau@gmail.com>
>
>Acked-by: Ping-Ke Shih <pkshih@realtek.com>
>
>> - Keep the Reviewed-by from Luka: the rest of the code is unchanged.
>
>Luka, could you take a look at v4? Then I can take your Reviewed-by.
>

It looks good to me, you can take my Reviewed-by.

Best regards,
Luka Gejak
