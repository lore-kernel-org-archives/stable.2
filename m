Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627636;
	b=2ZlqDTmXKIL6Bc2wzdxEUzaQOy0kQmiRRgmwjEl/vOVeDjraFVtBO96cFIun0I2Vnspb
	 ugoBsZcqjjMe9stPhpQPHKSJW6ugx6KjathTTiGVB/IGAWnCoLeqzN0S6q5W7fhSLsXw1
	 PeO8iSAYYkKyUupz950EIbIfunGbiE9vHLofAmZfOzsrEz7MjgoDHYrPv9FINpd6THdw3
	 Sbdfd7qBgE3ssLRlh8kLzTGhXK19bqbafDRhw62GqhpkkD261slMDbHogxw8crS92va/y
	 vPSRL4asdx8d9hJOALHTt/LsBQNsOgvhhmMahLv+P1YjBFpyiEtpKQPxzZJEPY1WBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627636;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z+NzioAQ+T2kSzNZLyglBTVekh5ZOpa6D3AHOKxmq0I=;
	b=agiarO6p+cJZXTTaTMaw/bqgl3IBrBX+eAf87aTq4gZfTaMPxKyDaxIDnvLGfyrv6s0H
	 6yuLB6UrRNc73msxDW5u2TgReYotYfY4+xKAxHKt2n/yByxlwmQJ8ONhlWyH74Ep29ICi
	 6+5LbmIi+/NA3CJkwPJ7WIBy0We6o0s4TMn8nO6osrh67VljmNOWxDzqN9cxQKGT7o/F7
	 Q4e2BvRY4ZFIOQ3/CqBtsJVy5GvdEvFKT4HUSe9hAEGImztU5vmMrFXi4d8voj83mkVMu
	 yWojgd5z8Ht+6cAufO0QBeVY3Fo4kRKv1SCSgyOptl3qugtZTiuVb0UrPRpnX19DpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ByT5vFXf;
	arc=none smtp.remote-ip=91.218.175.231
Received: from out-231.mta0.migadu.com (out-231.mta0.migadu.com [91.218.175.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA26B606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA26B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ByT5vFXf
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n5l1BpQkpL0ZX3kIz8xSAvS/+jQ0rf8/DXQoILeTw4w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798627633; v=1; x=1799232433;
 b=ByT5vFXf+zERYKKAqyPtZeHMEK+vbbfi61x6K8rpJBE62ZnKA8d+0Cf4Wl+aSk0RFCuvrLI8
 wqTJhTrWZL7fdQKnqXBC2j5UEAD7prdl1NDQ0GK85xR8Le/NUo1q1zrAX1QNaNMwipnzuOz2VgG
 w5ucFsZBkE2zCH/zZdoCJyz8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1a14cce96a9f6d8a;
	Wed, 30 Dec 2026 10:47:13 +0000
X-Mizu-Trace-ID: 1a14cce96a9f6d8a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:47:08 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: =?ISO-8859-1?Q?Eren_=D6zen?= <erenozen@protonmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_1/5=5D_wifi=3A_rtw88=3A_don=27t_?=
 =?US-ASCII?Q?lose_the_hw=5Fscan_error_while_an_AP_is_active?=
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-1-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-1-d74a1b17213c@protonmail.com>
Message-ID: <43E6C2F8-CFDA-4714-B27D-03311F37826D@linux.dev>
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

Hi Eren,

Thanks for the fix. Two comments below.

On December 29, 2026 4:09:05 PM GMT+03:00, Eren Özen
<erenozen@protonmail.com> wrote:

[ ... ]

> If the scan setup fails while an AP is active, rtw_hw_scan_offload()
> returns the result of the beacon download instead of the error. mac80211
> then waits for a scan that never started. All TX queues stay stopped, so

Maybe mention that the beacon download has to succeed for this to happen.
If it fails too, rtw_ops_hw_scan() already sees an error and aborts the
scan.

[ ... ]

>               ret = rtw_hw_scan_prehandle(rtwdev, rtwvif, &chan_list);
>               if (ret)
> -                     goto out;
> +                     return ret;

With an AP running, a setup error now reaches ieee80211_scan_completed()
through the abort path.

        rtw_ops_hw_scan()
            rtw_hw_scan_abort()
                rtw_hw_scan_complete()
                    ieee80211_scan_completed()

That queues scan_work, but we also return the error to mac80211. In
__ieee80211_start_scan() mac80211 then clears local->scanning and drops
the request, so normally there is nothing left for scan_work to do.

I think we should still undo the scan setup and wake the queues here,
but leave out ieee80211_scan_completed() when returning an error from
.hw_scan(). The same goes for the existing error path without an AP.

Best regards,
Luka Gejak
