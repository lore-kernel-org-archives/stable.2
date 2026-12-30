Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627765;
	b=Z2BxzdCtCaIpjPmfxIU0g0iUycMR7PEyrknkecB0qtZ4yfm0/aMjbjPukwgWxS2fsBOB
	 BaEkhRIRESb5ZlJON7ekCL5gh7sQB6zaFywKsPwfshIlcaF1Q8JG6jJ0twR3+wn+wkAPl
	 sKaoSD/iraPW4eNO2joIOyEX0n97yP2iU9mBvP21e7oonyDv23H8oyd8Z3qoom0Qzrwc8
	 v4r3HxIpG74fmaIqd6TbU8mbjIb/mJxgDHYsAWUhREozpJQHoM+OkUHELw/9Yufbwj9sr
	 avAmFPMO46gyMwkRYYA4vhBQDwBslUK+RbatKnpElWKbGby17LCyPQLVOLpWfc8ifKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627765;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ALjzZX6Z17f3OcQIPp3p4B5NXCESr0SvNlg15G9egII=;
	b=ZBDXhi++d2mPQtUPAZs6d7JRLFdFhL0RRgjvb+GSiPyOOmWbyg1z4HicgGTJxBrFX4yu
	 MYYBlbCfCIZt0QJxQ5mZ8gG9Idh2IFLYm4W4dASiHNnMYW1fy7VM9l8iL5zEAQg/Tevto
	 yNLEcVELjljPJGZOR6W2ROu13aswbvQyE9IKo4X+328D72C0GXHHngeUb+qr9XIbSw2Au
	 JAvUyrxhq5q6ha6z/YKIBijyxDjvYbL9Q2cUMPq894j0i4L/OkcXTkFHe8IwU/zUG9KvD
	 oMct4AZh5PkdodGpgLBo5cr64fRpOSdCk54RE9MCdmMuwo5La3JrRxctQNVUQCTSPkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VhNF9wwy;
	arc=none smtp.remote-ip=95.215.58.197
Received: from out-197.mta1.migadu.com (out-197.mta1.migadu.com [95.215.58.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F46606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F46606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VhNF9wwy
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CQsRK1k7cODOO51595V+bOHgKcYNI+vMPYJTRQ+cx2E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798627762; v=1; x=1799232562;
 b=VhNF9wwybgYGxNltPrHGkMTFttpQanFtnMv+tXrfsiikkBpaniisA3JxkdMG9WUlxa9eD/Ip
 Z5MKHGxu3KVSoxFpKd1bSv+MiR6l4UVCCTWsq0VdXRMSKTtgvcgQRYcSrolG0FoZBUpAk1KUH7M
 yKZNikbpszn37U47QVhjDaGg=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 739ad7fd1e0de4bf;
	Wed, 30 Dec 2026 10:49:22 +0000
X-Mizu-Trace-ID: 739ad7fd1e0de4bf
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:49:17 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: =?ISO-8859-1?Q?Eren_=D6zen?= <erenozen@protonmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_3/5=5D_wifi=3A_rtw88=3A_limit_h?=
 =?US-ASCII?Q?w=5Fscan_to_two_SSIDs_with_4-page_probe_requests?=
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-3-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-3-d74a1b17213c@protonmail.com>
Message-ID: <C0DA72D8-EB92-4061-BDB1-72013CBE6032@linux.dev>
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

Thanks for looking into this. Two small suggestions below.

On December 29, 2026 4:09:07 PM GMT+03:00, Eren Özen
<erenozen@protonmail.com> wrote:

[ ... ]

>       hw->wiphy->max_scan_ssids = RTW_SCAN_MAX_SSIDS;
> +     /* the reserved pages only fit 4-page probe requests for two SSIDs */
> +     if (rtw_fw_feature_check(&rtwdev->fw, FW_FEATURE_SCAN_OFFLOAD) &&
> +         !rtw_fw_feature_ext_check(&rtwdev->fw, FW_FEATURE_EXT_OLD_PAGE_NUM))
> +             hw->wiphy->max_scan_ssids = 2;
>       hw->wiphy->max_scan_ie_len = rtw_get_max_scan_ie_len(rtwdev);

rtw_get_max_scan_ie_len() already checks both firmware flags. Maybe turn
it into rtw_set_scan_limits() and set both limits there? That would keep
the SSID count and the space available per probe request together.

I think the comment would be clearer if it mentioned that we need one
probe request per band. With two bands, three SSIDs would already take
all 24 pages before we account for the dummy page and the channel list.

Best regards,
Luka Gejak
