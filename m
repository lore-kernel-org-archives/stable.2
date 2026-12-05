Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498038;
	b=OiTerUi8wgx5Jgbp2GfrV41UuDtE4piB5POIj9LsOuc02R5Al17/0nqJXfEUndmYMIAg
	 vFUbsRZOlGSv9VEe6+8NSFUI2l3OOmH9lUYXBXe4TFzJPxrn54vWJwLhYTwrpBEHi2+b9
	 PrnqOl8h+k5EvJWFaOgpl7yPHsX9gBdn/1UCQ4VtkCmrs2r7P9wDSNIql3+t4LQsToHK3
	 SQtmeclF3J41M3+MFF2flySvsPbW6XTrfCs70rt4rmofgI41kSeb+41Jxf9q2SBL3W5lF
	 Vd/dBqJjFmp5uVfbCujn1qHlCL+7/uFdZk7/cji0smagGR2dnu+P8+mVAbMnwIULYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498038;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=eiRBisi5BcA37N4igKjdTL9syDYsJn8iMIeE2KKdwEs=;
	b=gejhSck6xChJqasUtcO98tForL2rLdCnro48q3Z4qrIvxxWpySy1IrZpQ4+RQXd/Jof6
	 vEP5UBuBivJusarMcxp7PkSP1s1JYOK73zUtPBCmeKNnJs/nFFT1FLrPwAKtB3oMkXRvx
	 ZL/+JFGze/1E1zqTOlNuHT1HcFeOvDTORMyeBEhz8JnJk33iYVjXDgvj5j+Yi/esCAYKD
	 iSkxTM5CcZwY1VmemjQhpIL9XrfGOsq8ICN5bBCzuHiWER30bQ+iH7k4NFAlCbHz0QMcA
	 zHYh6g+Lev87yKNeeqhpmx0zJVA9rXyF/AUw/g9MqOU8DqEE/ADYVWdd9TX6U3Zue8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AsMBaq2p;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC9B606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 19:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC9B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AsMBaq2p
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ydwLl4ZjQF3RXgSZir2y0cfESX5A+kfltBjWmK1pyJI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796498034; v=1; x=1797102834;
 b=AsMBaq2pR4euP3VwkAzKeSG0pZpk0ZOBEoF8p9LbFLdh7WRBb4nT+aV0wGppywVtk6GH6TRp
 OLA7T2U7hwHZ0D2C67NNRs+F/4UVT6uil95aDSdZH/g46CQNzDP+cpnN0t6xYl8014Y1PAfdBqu
 6OSbTyqNUQIwK0bOdy7oaHbk=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cf1a75e599661b78;
	Sat, 05 Dec 2026 19:13:54 +0000
X-Mizu-Trace-ID: cf1a75e599661b78
X-Migadu-Flow: FLOW_OUT
Message-ID: <2dd177a0-c9a7-4577-93e7-7678a1252143@linux.dev>
Date: Sat, 5 Dec 2026 12:13:46 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>, bpf@vger.kernel.org,
 Vlad Poenaru <vlad.wing@gmail.com>
From: Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: Request for 7.3.y: bd71904697c6 ("selftests/bpf: Add
 compare_text_to_expected() helper")
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Greg, Sasha,

Please apply to 7.3.y:

   bd71904697c6 ("selftests/bpf: Add compare_text_to_expected() helper")

7.3.6 picked up 438147f7f601 ("selftests/bpf: Add tests for bpftool
btf dump format c") as a Stable-dep-of ff01f88a9136 ("bpftool: Don't
drop a type in the sorted C dump"). The test calls
compare_text_to_expected(), which is added in an earlier patch of the
same series [1]. Without that patch, the BPF selftests fail to build
since 7.3.6:

   prog_tests/bpftool_btf_dump.c:150:15: error: implicit declaration of 
function 'compare_text_to_expected' [-Werror=implicit-function-declaration]

The commit applies cleanly to 7.3.7 and fixes the build. The older
stable trees do not need it because they don't have the test.

[1] 
https://lore.kernel.org/bpf/20260828215207.3105313-1-ihor.solodrai@linux.dev/

Thanks.
