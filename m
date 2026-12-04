Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419092;
	b=kdLUJtUAXZxj21NDVkA+Yu6DMhs8FnoH118NhNx+E7xyifCl9OQly8rhdS1PHQrcWm4E
	 OERYEE1j6wxP8E/OjgrEt9mkKaDAzMkEIcV8KUwBH67Ua8PyWPqm8Uv5GCNHKZJ1l20S1
	 yEOvrbf9izyaZVWS3hQpO2hMzlL/OnM364hhQoHTn2GIFAwC5E67wdv50r7AO3Spam2X2
	 NeLu3CX2Jo6JH13YwfFsnr53uYJIxaSNR0IZNDSgWpe5WDI4bt+3VPgBdugjnv76FYVVw
	 rDSXR8u5hWMnW4o8K2D+C11p4WnTucTix15qLGOrWe42EUTmhiVZ5qgp/TDbdyUZ2OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CURIHkoZshuQth7dQAqT2fxUbCosMBKsIfrzfL1uyJs=;
	b=EzS2yD1rYMAD6QDObjRtzsyI/u15Hg6CtaZWpOo2Ic4cOXX7RlIerbrkhOXppH/ksdfM
	 MXDaOTZZ7XuI6LgC6/e5QidzChknofZadrSB1yhTissu5/zJlxzc8ct/ytWrhr7gzBovc
	 hGddFmF++A5O1K5jtfT3Xkh/Nj9ENbQt7X56pXP0Pkhg9ltXt8M5nmr+OycNmQtcT0n6/
	 gB1IoPvXisM2JMa8m5yYDSuzt/vZgprxCNNa3dcoLg99AKsSywffKpzaPXfemnt4Z48do
	 cKYNS74xb9QXk2oYjLjhV8Eva7Y979+kHjk/9nATKdLIhtakYAYLdjMAjg4Kw2TAQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=bKNwjN79;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C16606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=bKNwjN79
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso1743396eec.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 13:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796419091; x=1797023891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CURIHkoZshuQth7dQAqT2fxUbCosMBKsIfrzfL1uyJs=;
        b=bKNwjN79Q2QwcspDlgrJc/tGk5dcGXq4wAF0s9xE4C43BksGjqp7LFgxLg3BgUuyaR
         GJHLctBVdC9ROdlYaLyDsMEzQVcE1WTZS/Q7uZ9WrDe4LhOUdo2yT8y8ej5C5caZf2Kq
         FB5KRrsR8wfusRgIFTwXhWRf9s9qYhk/tWU9AeWLVVILAsngrmHoPo7XEwDJU0Ex/SlO
         b6u9kAQ1Vjf/a2GfSiAWfojoIx1h/uZNly+2VxPOqQrsgnUr+3ZgFx4C8Ueb3Edyk+PH
         1mRWVm/jBSjkGueiAzbASG46aUxfPMGRlqz9mO9Mkwk/Blby0u351PW5wYDIn3RZE4zo
         u5rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419091; x=1797023891;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CURIHkoZshuQth7dQAqT2fxUbCosMBKsIfrzfL1uyJs=;
        b=np8eqg8dUxUgZrN/UstcZRjQ3hW5HR3rakmjTbZVXZ8ZGRftfJOUwndVPLDi+xWAHi
         yo5tRIGFxki3snloM85d613fiwh+Dke/j0HspBWzhOOU44nmKd6Zbn0ovqf451bssJif
         W9Bza7jSypQRejJGRHywO5i0J7gMXKi4tjgz99+Em+W9zhLSn82/xBTEBo0iAGRX7AVJ
         JbSMHlpg9C6EfiSBnFyUc5qnTu6wIHaF2ML5OLBqwzkJnfpUQugB9jsHWw6sdKrDO63U
         4dIqH5ZgUSHs0WvJGN2XB8YQ7oYze8N7LkfeMC//efUkKMsvrd36YqPjyPh28UYOcJM7
         r3Mg==
X-Gm-Message-State: AB4q+uGWEDqKDDuDvoddUREzW6e8jLxKe8xElBgAmpcrG17G7YvYku4M
	Kl7GAMfw6nlwzUdSxaQIK90jynZTV/tkqdMr/buqafC1rwbOrv2XXxceWvowAG8+GrcBrSJOMeS
	FmFuhpeo=
X-Gm-Gg: AZFdTZedNdSMIhySPO8NC8cthNfTz1DOVL9kHpFQAXICR2CsvaELEXgl+RHGCpRDY8s
	lwqpgEb+b6ZmPnd42S5jDEo+DLfUz8hQjfHp812wEe1X4CqXYkz/lTNGgRNVXQsilzRhLr/NRpu
	TilXyPKeujnOf993lucRcqb8FaZb9qLWt+tHt83+Dk3oNCHhKdTrHsp57++hNlTv2so3BpfyQCk
	UBC9Zc5UevM2xDoso+DFJuoJYwSI+xavEbP7taOP5+dxTmRjGl4r0ihFGMofwTzginrz+hL8GpA
	AL/BydEBMYYTjyvJm3/TgqxZyCHm0tand1DosYrMBl/3HPTLd38qmvzJpdjQQvGs99jzU7+bvOy
	4zfJKr8Yq/DpCRgg/E+G2iJaDucLTmG3omgBMhV9Zuzv+Tzov+ftyQEZCCv4m1iIb00ItWcI821
	pqFm8CdV7fFSTFGmiHrKWTnDD1RuxVQQNIKdFw28NHwUSAvwqPkQpnHn4S2BJK5/LqO1o+YofWB
	UzVTWXKecPLjxfCGOUrZu4ZLrfK5RclS+9cV17exQFvr0coBMuIQdReHADHpyV7maZG7KTUE0kt
	P/thZ7txTnD0JZbMOgiYxHi3xCO88Bl94WNj37MJ4n2CuVYKkE4qJdOAPE6BcJmSuI+SDWc3DVQ
	i7qyYD72paJ6bSP6c+YhhMZquyvc=
X-Received: by 2002:a05:7300:dc10:b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-38742cf7d1amr8104549eec.8.1796419091254;
        Fri, 04 Dec 2026 13:18:11 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:5df4:147d:1396:804f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm11098929eec.5.2026.12.04.13.18.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 13:18:10 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: stable@vger.kernel.org
Cc: lance.yang@linux.dev,
	ziy@nvidia.com,
	david@kernel.org,
	usama.arif@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org
Subject: [6.18.y] Please pick the THP migration deferred-split fix
Date: Fri,  4 Dec 2026 16:18:07 -0500
Message-ID: <20261204211807.9645-1-artem@trailofbits.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

Hi,

Please pick the following commit for 6.18.y to fix CVE-2026-46017.

commit 3bac01168982ec3e3bf87efdc1807c7933590a85 ("mm: fix deferred split
queue races during migration")

On 6.18.y, migration restores userspace mappings before requeueing the
destination folio. A concurrent unmap can mark it partially mapped and
trigger a warning when migration requeues it. The fix requeues it before
restoring the mappings. It also keeps an underused folio on the split
queue when the shrinker cannot lock it.

6.18.27 includes the migration prerequisite as 944a6864aa06, upstream
commit a2e0c0668a3486f96b86c50e02872c8e94fd4f9c ("mm: migrate: requeue
destination folio on deferred split queue").

Both shrinker prerequisites shipped in 6.18.51.

commit ad7c7f4576a5977b4ec4ac5dd090ab3f81ca7c6f ("mm: thp: introduce
folio_split_queue_lock and its variants")

commit 776bde7caf80f6af72b087cafe7d9f607b14716d ("mm: thp: use
folio_batch to handle THP splitting in deferred_split_scan()")

The fix applies unchanged to 6.18.66. It is in mainline from 7.1 and in
7.0.y from 7.0.4. The fix is also missing from 6.12.y, where migration
still restores mappings before requeueing the folio.

Compile-tested on 6.18.66 (huge_memory.o, migrate.o).

Thanks,
Artem Dinaburg
