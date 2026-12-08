Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796770715;
	b=LK5anwKvqs9fgKddfG6eO+frXLQy7CICNMeKwxqMkL0jbQQDoGbZJ8SkwMxSQMzFT4Sc
	 sliwA4LIG4nlqU6eXM2eeSMg9ILLN4GpV108tD2eAVgCcKVqPbGus+3PbTUQIMTQfC8rF
	 xVXUGlWqbLYSR5HC7vifnuIDQJVusiWsJ4/rdBshHHHYUpz7fXsrS2P7zmkeczOhOj87T
	 +aR2m32lIq+tL0M7mf+Pn3iKj3TiHp2ZqhI8h30pFEXquoulgDo4/YT3pa5g5ShxFxMpc
	 YAZZLp4evgreCegXUdgx19xNpyoWYu1KEj9GFazoWD/gDDZQ07kYeQf9SQqzWjAtrrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
	b=sjP5//uFXn2ZV6LMWjf7MI9jjEBHNonwAi0AQ+zdxL9Nf8IXPc0j8yetKloqXAdM8cYY
	 LZF5UtMPxQZRZ4sEH9PuV1jCyRSxNmZq0kmSkFvqXeR2LC7Tx/TZdj21DYY8O9diViLFR
	 Rxr9utpgXFrIodh0lvmir09cr76wKFQSUtOkFk7AD6i2L4r26+sUWU5vFsNK6HZXfI2Py
	 UU621P3/wDcVUwquu2HHLUm3jbz19v5b1/nJSJmIyRywKI0hhU2hEyHx1VuYSYHF/k76x
	 CsD0I9QHS/Pl2nH2WZRIfMqOsR5t8OCQbyMXqca3gDdHX0pSgeF9wsgU2FJJGzsOiWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTL56mX8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EA5606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 22:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29EA5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTL56mX8
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so83144241.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 14:58:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796770714; cv=none;
        d=google.com; s=arc-20260327;
        b=gikz9Ej9kXOjpFcY2znZR1y3zZ4Q2TJr73fs7U0E/FvHHgg97AeYE1p4f3C1bnLtFU
         G/NRxqDawz84aoq6wzK7+uVi1HfnrKdwS5C8+4Vsz0LKLCT9UdCGWQGk/xHzpQ4XkRtL
         E/5c+EqSe6pg2PmhfH9kGSiS93VpFo+GbQE2nuylzWW2SkUmR+AFmIGigLy6z2BSeEAR
         ZBOTEL19IG6XlpDbjEu+pVX4h5wU3roGHGV3E2HEv55xHAe9asQA8HPFFzxvD4xIJ7Ry
         Jtzm9H0JVMJRva1zRMgwEhp5Zjl9B3XpORvIv3OUAggXvX9u1aSP8tyI/AJZ0koMIscf
         EcnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        fh=Y/179LZFWRmuvENOchsPZPY/zX5vYoAP4vWCVVw81bI=;
        b=hSSU3yh9dCoZUTxUQz0yBkgYl44NdUzs2kuCJdUIfVTe/BV4/ceokqNv6hEIOnxj45
         Mz4K6JRbNUHjb+UZbcDOonmX3UrZxl5p4drc5KBK5OvL1SuhECaKwqC0TO9mq88VwkPG
         Xf47oARcPVG1E/1Jo/NM/G9obAwa5T8bavQRFC8huIMeA0dVq/4xFZH/QjVhaOiPt/G2
         uVbIqzTYKncsx0/28lL1+mUtCjjdMekF3woMFk6ZOH61DNionPPyQxvidlvJNAfy1Grf
         /fyI0i4KKjmFNwV0MedJkdAL5C1TJnVWmW6GibkgwkbwICuHZRgh9kX4dd5H1x9eFB0M
         5YCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796770714; x=1797375514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        b=OTL56mX8Wuep7pJkNcV+S3AYaYCt77x+VjrByXGV2kcZ8pmkSHyn1goktb2/BdzzVh
         UzFQ4dRDYYtiD4+ecHB4eEAh/48DDTxA+u+dwhXFpRg8Ih6Nh7+M2XKK+LnVmPJ8ZUO1
         cxzxSFLeZKZNxVnNycAXy6XGmN1tYYUPQUhuNPSSJ9nRJWZfmTVioF8EKrBPRujJK1q1
         H2NgpnYyhLF2b+xwwA7wGVxA4hfmFsmDl2xX+C5wH4zLRgXtANchKM49c/QEulj40KAY
         igiiZB0u/7CVYCWhD+xHOmdx/0VAxQHapV6XWCo/gVDcXyfACNXCK5Ek/VDTPpQdmlC6
         NzWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770714; x=1797375514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        b=ma+sdMKpxku8e6UGBzpvpjzJ1pTfrkFmSksnQmFtkiuKIhh46rrBtmV2u8mOcuz/Ej
         UZWsFv2n3q6QchZIGBry5XzhV53ym/GAeMoONyR/xPnTLzuxW6jRYgZ8aLJj4O5ZA9of
         OM+7Gmlf60kiaM9n/OQP42F7sv1UW0DrVpoHYQG9KPs0sg2BoDhaLdKFrr0npseYq4hG
         pnuh3gN/0mEUiXVP4abunDJvbeTnQovIDeLh2uZGCGlfpz+yT3yNaJQy8EY6uGp5iTXk
         bc1Gi6vmyFkx4Bh6YPyyikODOBHAVEnr1F/o75t68L2VDqjO44bvDzT5d8qwxKY+QgTJ
         xBPg==
X-Forwarded-Encrypted: i=1; AL+hErH147zZ6/pLLrruEMld9j4GqUeHUqwllqyXjbvQmXnqZphDLP+yL4PWpLlz4vlUiXcmtdDhXuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj2fjmi2oOoA2valuvRSYqlY2HkhNSrCtWJ8zurYnMipAEUrCx
	cXyNgr+LuNQ5T9fxFp0INpYQOfX3VLx25Najbtn+6/hRpwibOAn+SRKjT8N6eYf42XBGt6cULNA
	agVnj3KEbp2M/w/EWINZoJGpBJb9FiyIv/O7O/i8=
X-Gm-Gg: AZFdTZfL/5LfIg018JYJ/fnnSJPlNAVkEZDmbgtoGqG4kxpOBxNMj0ACmPMfdiwiwV2
	7bsMAVscA9QZA+gCOrHcvAeUShTFf+zCE2gR/sQ8ssMFrSvAjWuFyPhRCeeT1qWdryHFSZHswXD
	A4f97Yx1iymlsHnLnzIFVEoRWs38s0O6oIwq3hAwc2/hWQ6XITSJdAzHpPG6EdgpjgSYba/VRtc
	4Vy9910MCCpw7AQ9VwSLM6LGpx0+e3pjrmjNQ++hUmxIkad9R+gT44g74uUyTeiVipWrlGSJRX0
	24YmxJopSj5kB/K8GKgNqpLY91wxnnipEyzDUL1Nbb9xWYG9QIyKea4hFzHOqcrkU8DkWAh7uKO
	jeV+T2uCP7CBvcvXbLiGIbToiIpOr2VUokewLr6D8evfJLluSE9kYPJqFvwg0AhYkIufAPAOCYt
	9YL/pbOwVDnGgIfZL1gS49+kuOMmO/MVDhwCNo2DV53z9xBQxmBtSx0EiN4kIHoFWzpSFzEsHXO
	uNOTB8tx5t5ZyjdwBdl3zMuF5C63y8=
X-Received: by 2002:a05:6122:390f:b0:5ef:f645:f785 with SMTP id
 71dfb90a1353d-5f05312e251mr328675e0c.3.1796770714071; Tue, 08 Dec 2026
 14:58:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
 <20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com> <87o6av5rzi.fsf@bootlin.com>
In-Reply-To: <87o6av5rzi.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 15:58:22 -0700
X-Gm-Features: Aa3M54rDuvjPfCZQPaLUb_icoRXk_bXD8Hsa_a6gJajgG9UOr3Nvlh63obgbSpo
Message-ID: <CADvTj4rzDvaBb9kSosZ+yYSM73sx2zLS96PpVABQBQ+9tz7uCw@mail.gmail.com>
Subject: Re: [PATCH v4 5/9] mtdchar: keep MEMREAD data and OOB on their
 backing pages
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	=?UTF-8?B?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:26=E2=80=AFPM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> On 06/12/2026 at 02:58:50 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > A MEMREAD can return the same spare bytes twice if a chunk reads past
> > its last data page
>
> I don't think so. I'm sorry, I'm not gonna bother reading the rest. If
> that happens, then the fix should be to prevent it.

It happens on SPI-NAND. mtdchar_read_ioctl() limits the data and the
spare bytes of each chunk separately, each to erasesize bytes.
spinand_mtd_regular_page_read() walks the pages with
nanddev_io_for_each_page(), which stops only when both the data and
the spare bytes are done. When a chunk's spare bytes cover more pages
than its data, it therefore reads spare areas past its last data page.
mtdchar then advances req.start by ops.retlen, the data bytes alone, so
the next chunk reads those spare areas again. Raw NAND is not affected
by this part, because nand_do_read_ops() stops at the last data page.

For example, on a W25N01GV (2048-byte pages, 64 spare bytes, 64 pages
per block), take an 8 MiB MEMREAD in MTD_OPS_PLACE_OOB mode with all
256 KiB of its spare bytes. The first call reads the data of pages
0-63 and the spare areas of pages 0-2047. The second starts at page 64
and reads the spare areas of pages 64-2111. Userspace gets the spare
areas of pages 64-2047 twice and never gets those of pages 2112-4095,
and the ioctl succeeds with both lengths reported in full.

A spare-only MEMREAD of more than erasesize bytes repeats pages on raw
NAND as well: ops.retlen stays 0, so req.start never moves and every
chunk reads the same pages again.

Preventing it means stopping the spare bytes of each intermediate chunk
at its last data page, as adjust_oob_length() already does for
MEMWRITE, and moving req.start past the pages a spare-only chunk has
read. v1 [0] made the first change alone, in three lines.

[0] https://lore.kernel.org/r/20261106-submit-mtdchar-page-chunking-v1-v1-2=
-2973a03531bc@gmail.com/

>
> Miqu=C3=A8l
