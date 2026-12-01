Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122320;
	b=K826eYXGLLSCmZAnUrMnxXoQRjGAyB0QLE1jDcJ03bTTmc8ysRVfyvyGh/xRlWkmFNRT
	 GGFpVEnzyFQ2x5ORORn54EN5xCdY+JMxISx99dskFmm6TErsPGpeMK/Koy34zL3pfrGFi
	 8H73vLDyP0/QGir8BkhQz9nJ0lyb7wtxs6nuUj3OxulR0XQdJ0M3fedS3jV/KfcqTp8s5
	 YOKWyTjddAcOMf03e9UZsEsF4I9HD/la9L0HPiMppJaYMXEKsdwdgMhd9UG8PwtEr/6ZT
	 CEjuKXE6V9VOnKP6TUoGjGmw+R5HSn+fthxn6bUO6NW8Q4yPNDrSfsqB5uwBT8MHMqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
	b=X5h22mbx09vX124VJb8GQ/PwevpzAU2KzpypiE9yrT7FJsfFPXbQnLMJxOzM8EWnj3QO
	 cRreUPwbmOHPsIocz8hjwlpvZeVeMIAiacBiE+7SQvfkfDs/eocqlBNzKKNqrfTB1fBE1
	 iVJgsQai804ClUFaSoopgm6itU3Yz+R2yv33L2pP2muh9CC8R/Z4k2FsC98cWPz9MrMm3
	 v+QnVYlJKYKFjAGfjn/JgROmpxvCtESQ83XCWc3K3qgvA/NKLLsF+xA/ExzdVpplDgoaO
	 jKC7m0EfCjXfHGCXJEvigFZUT4hzszMjs0eiVoj9WUfDTRkRDgoFHWbiK9cvo0zpONw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXLFszeO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9736606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9736606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXLFszeO
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e49de1d8bso3876461b6e.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 02:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122319; cv=none;
        d=google.com; s=arc-20260327;
        b=T+PqFsPyxnzc0SKo8y3yqxa1BFmfemX7mhG4fi3Ke05hNAjrQMN8x4H73K0gWbbnn9
         Aytl9ytweb1TfQ7ZWUxLLFYZBrJ5992rZvIZk5bMXnZWsbD5ojQR6tTiEiG5W7tWGOJW
         tf6EXIgMJu8K8MKRh5h0VbZ+23b/G7DGYwCUR8vNghtDxlDRmHGNOnCOuMVQ1Q1mmMIb
         CADRnUO01Sy6rbixW9mgfn90eynWTcq5SSU90eXyAz/M6Bot4U0cIQBVZKGQo9f5LPUD
         O3Oo6Bwj+zBSC6+gW6U2EBvH0YKvApoxyHzYsR2hZK5ZY9eGeXEAAJIUXLsG3ik0k/MW
         EdrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        fh=eTX+mxzRR7qTHioRGTU5KSRc2C27KPJDQEnj8sNJaS8=;
        b=mjBtNFb0Ze1HHMuoFwjYUblvLIEKsbF6BdPpDlsNcjZZMIYSth8KNdtUwQOjt7yqPS
         ql3XQ5FMOPn+QdEhJ4Fzit71Thf04eJy9mKftgTjwYIYK71YOWIyEMmwbEyB2HmXZp2M
         Mmf2mS5ISsa/DeQxIMTDWI3DKHpDmAIYjAvAQGkmkKR3c1I+kbD0soX63FwOtzM4WXTg
         bmGWGX/Nzl9VSHn3atk23fY3fAfz1ETfltoU+/7qqRMdHT1pMFx+IMAapLYx6wLzxrju
         Yx5MM0PeLF/72CsxlZyVm06BnNBOKybzrDJsCO+gsKywc16LnhDmV4/6dlr9AwtOi0wv
         0w/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122319; x=1796727119; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        b=RXLFszeOJFN7ws8RqTRZC9ocsdjOoTRu2bFevEohamiXNRRsbdfN29tMdvyQpnKizH
         lbwTuSyhxPt6kSF0WgOcw06XXj/1bGyZ0PV5erLsz8wKuKkVxvOPNyj8OrIofCDvUNbe
         TJHScfAZtdnfWwKZsNcbH1L5UZ0kF/e8gNFuhErKlh3ziPTf77KUX5hwCrmNP/McKpU4
         prs0vgcJ92rH28nqpCbB6qOI52Zgzqv94cSKmvK4F05fFpCXEfu2nHDFXG4ky+wLpIan
         RPvPDmw42ZYq01FJ9s9hayHb2AbjcFiyD06jA/h+fqoBQxSsy33OX5Bo9Tm7JgjJN8o5
         Lujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122319; x=1796727119;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        b=QG0wUCt7LGQYTcPm+K9+3vDTV6JZ3gZIO3hAXOygGMVHsWDK7GfV/KfLUClqzC6ybg
         6XNOlBrPZep7upR1wd6Hc+TFz7MyR7ueI+5cEWdxPQwVk0Irv+D/0vlNzI2sfAwzMdag
         ABdUlEnGeyIY61j6dkyhwMd3YQg2qtcRocXdvxsIczYPCLhBBGVjk5lS2anxx07yEvJt
         3YTBXAxWPQqwDS3gag/3CAs2+bcV5WHUHnAjh8Ft8NL0dXJhhINuCdXtsNatKcBOoFDj
         NVxjT0qNmQ97YwEdMbes2fgTTW5eFOZ+ZpyV1Ejij30SjmgZZA08Cz9f1pRLLqL9xVpm
         FFrA==
X-Forwarded-Encrypted: i=1; AL+hErFyaGLVKieX4GB7JoxAGzOH9EshpiegcjNvc4LDeavWy4sgP+AeDGXlY9RIGIFtQFKBgsueJoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DeKNzzcV8QVQCWkhQYXys26mOHW52JXS32T8Bpg5xSQBdfdGJ
	aBWitVLDw1sSTKu9pCHP0j6EX8X7osOhE2enM9K67P9troQCXiTv19k8oD1AtiluUjRlyWQCDWk
	vo1mZFWvIabsHb6Mt16rNUmopK2L7Hv8=
X-Gm-Gg: AZFdTZeQa7ZJ5HFgM2Fq4ooP1LE8U12z0upqZ7T1v6S+PnHY1PVossf+z44VCRt3Zqb
	E96XlzNl2M5mSZ3WxKUUHFgDf9uJfACiHB70xBKu/9BBKVHSOuDY2PDvLfP4YWb7z70USjwFMDV
	PWUfEuQb02J1KUl9Ynz87kB4HeJTRs7FLZKTssBkE3Q1S4Cp1ji3kQ8KvNR2yj3g9ZRfLC3EM/5
	IVUtrcntKnF8P3yWfwPXKpptIzRbm8rMBc174nCLD1DLlmanr2nlSC7vWsD6f+7OREP+hOuZgth
	E2d5hGU1UjyZ9L98tdV1+5+wuiMPGXry6uui68thZuLSxzDf/RXkYcTY+ieFVkfI48I0KFxowe8
	83FSvnMwlGPLfndhJIIT6yZ46K9tNGx2j3xQlvkUsmXqQjPgF0kZSALNisO6QiYnBHA==
X-Received: by 2002:a05:6808:3193:b0:4cb:f21c:a794 with SMTP id
 5614622812f47-57a0ac257d3mr39795770b6e.28.1796122318680; Tue, 01 Dec 2026
 02:51:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 05:51:56 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:51:44 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lee Youngjoon <getfeus@gmail.com>
Date: Tue, 1 Dec 2026 05:51:56 -0500
X-Gm-Features: Aa3M54pivJnHO7ePPmprNgaqqP3t_iOPvscedcgBJjkIt5ez7U0HqvnY6aG6R98
Message-ID: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Subject: [PATCH v3 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The Huawei MateBook E Go EC reports connector changes (0x21) and USB
port updates (0x22) on the same threaded IRQ. A failed port-register
read can cause an empty acknowledgment. Waiting for a USB event inside
the connector callback also blocks the IRQ thread that delivers it.

Pengyu pointed out that the proposed EC acknowledgment fix used a fixed
port count while the UCSI driver read the count from the EC. In v3 the
UCSI driver validates the initial D3 count against the register layout
and uses it to select the port. The parent writes the resulting mask
to D2. This uses the existing D3 read and preserves the zero-mask
acknowledgment for a genuine empty USB update.

Patch 1 replaces the PAN ACK patch in the platform series [1] as well
as patch 1 of the previous USB series [2]. Please drop the earlier
PAN ACK patch if taking this version. The separate short-I2C-transfer
fix [3] is still needed and applies independently. Both in-tree users
and the EC helper change together in patch 1. Patch 2 retains the
two-second deferred recheck for each connector.

Changes since v2:
- Derive the active port count from D3. Use a single byte stride to
  bound that count and index the port data.
- Construct the ACK mask in the UCSI driver and pass it to the EC
  writer. The EC driver no longer needs a connector index or sentinel.
- Rebase onto usb-next. Keep both patches marked for stable.

I cross-built the arm64 Image and modules at each commit. To exercise
the firmware interface without reconnecting a cable, the host test
supplies D3 replies at the I2C boundary and records the actual D2
frames. For a one-port reply, mask 0x02 produces no D2 write. For a
two-port reply, mask 0x02 acknowledges the second port. A real event
with mask zero writes zero, while a timed-out recheck with no matching
update sends nothing. The tests also cover changing port counts and
pending timeout work. The short-transfer case was tested separately
with [3] applied. I have not run this revision on hardware.

OpenAI Codex assisted with source inspection, implementation, the mock
tests and drafting this series.

[1] https://lore.kernel.org/r/CA+m4KrC4-oEkg2_+_B=kn5ObqAd1ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/
[2] https://lore.kernel.org/r/CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com/
[3] https://lore.kernel.org/r/CA+m4KrCviR01-RnsX2RkaCUr_iXHbQjObtdiUmRfZm8ooOGWYg@mail.gmail.com/

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/platform/arm64/huawei-gaokun-ec.c     |  16 +-
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 147 +++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |   4 +-
 3 files changed, 97 insertions(+), 70 deletions(-)


base-commit: 9357829ac604c28510b71b154cb6630af81226ff
