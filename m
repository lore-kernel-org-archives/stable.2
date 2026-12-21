Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844916;
	b=q6ydKhAWiVmNF9r1g6DrkSMC4kvoPnzUCz9Q22vXQvPbztyKMNzmnRWvL3RaQfppRUDo
	 Mz8oWo/4O1ROEC/i8ZltChd0KTG+BvxiMtqD4e09mYQ9R9bIbYCodisPpNDED/Z3xBbBV
	 C0GafWhaCo8lICCY3tVThA8au7G11mTtvseFhzRcCtsNHFub9mpsaQLdCijynKz4ItkiW
	 G1vmUpnyXyJaHaR8rjsa1Gj9XHM1T9+PtnmWH5YiY0OUPDCxGdiuAv4ois24IRfpXMne1
	 Vg1+Oim4spKfPBuw4TKxOzRdSYVwZttizXA1RalOAAT6kagrpxAgP50Mtj2y9uvWzWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
	b=lfZk7Vt7z3bVkXN78UWOAXL/NihcTg6Pl1ifNj54Hiwr/PIjK+KsMDD1JHrHwZHXzZW6
	 JxqKQBJgG2u41YO/JtLUMrFgj4HUn5DBfmwJFz3Nsa3G0PE5psKeCChpQnyrOFRJyuJkI
	 Gew1Jh/7iV7z5pHN2Gn7akGDSvNwpEVcWKh96c3SJKAcnb1Gn5xAExlU8nflGhY1339pW
	 WqZmiRlwgtq8tJiIPGXym33ild9/dTsSH6jza07dp1lfGYLuUQt64hJ9YtUV6x1yR8Gs8
	 Yarzsa41Rvi0DmgLU/NfKbsUgTHzOCgApFrkRLpgLhRhXqJbAkL7u5hohwBHO3Yy5Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWBvzy2d;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D7C606A68B
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D7C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWBvzy2d
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1765808a91.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844914; x=1798449714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
        b=FWBvzy2dNSHq/O+3EyykumButTu8/jFoY+0i0WDgIajadPSDpykLZ8dlxmJWrqWBMq
         cCqjtOzgNnJfg8FqpgKdTTFhwRwaTOy5gpwPWPOut939vnil+xGIjeUnpgN01cR704Cl
         WKN6QUZmkaxOA51iEVRi2C3R8N6TfxQtsjFSi/FRdcAkH1mNi6lPWhuqNSs4jZtSPp+e
         PHYiGH0K3Cn6vggqHI3ikxfoh5g0arqHHz2aPgpeJ9kKc5U9dsKwUqOKSUIw+IxVfl43
         yhaHlsazP0WzN7jJhONhmPvR2LEES2+bEOP2QtDtKHLevt6itYp5h0gSGc59KCfPBz3s
         NbPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844914; x=1798449714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
        b=CCoIPDUmjncIk4XcPgV2moEPFGTZ259HlzUeTsgO+tUcyHoNiCbNth8IaWEmXFVMp5
         Yfku9OiSM8VxqhHCX866mgM2xLBmF05W7Lq1QG3oTmZYCOqE0VH08qK2pKV9My5nITRQ
         fx1nG9VAx/K2dW5AjZmvixcHjp5/pfiFB7B1a6cekXPidu8nbM4nu7NvRsZVbwS53qDI
         wdE4bMFEHpPfxtAg7l+0oIdgEUWOy78qCswNAXKDU1OKwc/o/6AyyWdQ/qXWhjacO123
         e6C96nlAdY11J9oOiDwIwKHTZ7QcmdTWtG83+EojAhvDlOofMVBTb8ug+jLkUpohg7Up
         nXAQ==
X-Forwarded-Encrypted: i=1; AL+hErGZQFpXrFxnotzoWN7rmOfPRbeT1Hr8+6DE/21u2U6Y1QqZBv8muGd9HLQdnXrcb9aIml7D5wI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyQwDFZGCA99dJIvKcNWf0SNkTFAVZ4OHGP7+FGRYQC9y+wTjR
	OAIKvzMu6OGbuaZu9lVZt0d8zIanU44ZO47tBpuvh0fDt9tvtp1BtQY3
X-Gm-Gg: AZFdTZemkJqsp1MFEJC5r+ovdF4aF5PbymNM3AqzJvb+i8daafSyJgw6w3hn3ZA0Hzh
	xufmXGAvAPUlOrS5FeilUdWCTDogG22+PUbUqoDAb0Y6gmNeE6lHC15mCBwASqXZuluNQQhy/ei
	u9ew7RE0hpzVwRrjvPhr+5Z43KwdzLz/OU7KihnW+v+m1W223TNLYZ2oFmG0EZdNrq+ON0sFEAK
	WkE/wx2PQfBDsil18Ib+DRT/dsq3T8Gygb98jId2GstZeyPFhngUNlbNjysfYe5Iwr6e1SrPSsd
	1dx/Kio1ICkVBkSoK9oPcBKqpPbCAPrmI4Lii1pqHujsRIcn+geMjhyPZo9bzH2nfnAIv2rswx0
	CjDxJP/9WgudZ329VL6nuQiXIpfZzN/ivz0Npxs17AleOZw6XZ3xDWCHSbg3z4cOQC7OxlM/jCG
	/8t3+gthNlAd44z/5Rul4Yrg6UgeAH5rdrFdrOaMF/o36c1BymOi7thndml3OjQ1kn1uhYsxCaR
	UwE9WkkQLS85obrIgdkH3cBV1FHtY5VBac04G2Whg6/CUCPza4iZuuWPMWd4a6BcU264qiTSoWh
	VD/lKo35aqSyVWaLgryO8WQqlOAMy3O2NLuiyGUwM0NlXfIdK2PjTzELsNqck2bXrWXnl8IiIQ0
	ykdZr0A==
X-Received: by 2002:a17:90b:1843:b0:3b9:7539:240c with SMTP id 98e67ed59e1d1-3b9b4174883mr4229861a91.32.1797844914044;
        Mon, 21 Dec 2026 01:21:54 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm5010439b3a.23.2026.12.21.01.21.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:21:53 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Youngjun Park <youngjun.park@lge.com>
Cc: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap is full
Date: Mon, 21 Dec 2026 17:21:23 +0800
Message-ID: <20261221092136.44915-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayiLnOAV/tueUSia@yjaykim-PowerEdge-T330>
References: <20261220142710.2727-1-lianux.mm@gmail.com> <ayiLnOAV/tueUSia@yjaykim-PowerEdge-T330>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Youngjun,

On Mon, Dec 21, 2026 at 11:14:52AM +0900, Youngjun Park wrote:
> Reviewed-by: Youngjun Park <youngjun.park@lge.com>

Thanks for the review and for double-checking the swapoff error path!

Wishing you a Merry Christmas and a Happy New Year!

Best,
Lian
