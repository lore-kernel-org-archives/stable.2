Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170977;
	b=zfOVr/1UMG31wTVjwfHUfRMLNwonKGpZPwve9OTSYPu2zXlsUYyf9I2xuSASQn6ZRX6k
	 lDKsiAvWrAuf/vfnKIf2LwZb/9mYjExaJTB4qrQv2hHK9ipwGhhIOFlqOMjG0NmnpAc48
	 DUuBI5z38CseHBaV9NmGp1tDw9rjiXq9lEtp1EsbT+r9/BiwSZtNVwzoa1BpWwybWXiMO
	 lPlg+uXZv8boDDchKqU2cRl/bKc73JwYGNClnwh+JscS74Oo+Z27Bwe9y6wQwSmV8kgVX
	 Mzbbm/aHLGqTZOf2aTWJMy66SnQM+CLvUepfE0RE/LSQM6I+VtukLo9gWj01OFNsYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
	b=FXIEnuS6QscLBsdZGrhYjkrCqsD9s/G00m1A9YHUkKGJaQVw5GPU5FJyBHIjs5FF8Hte
	 SH1u6ZiN3eIicC55hdlHBvoqT3pMOitTVn2fFN9wuoQRbCQ+H4wvD0vggRN4F9jeeM7TS
	 mI52xv4iIRPEdu8eq1Oev3r54ZAqLuWxnMwOwTIqIL13wDTybG5stlNCPqOB7x3yJUItz
	 oGXXyXdK9QF7A6hV6zvMFmUuONxnEj2UWUjLxoY3PhIfu9N5GfypfwUi/N2jWyKel+Bp8
	 xAW73udfYVyh4eWAr052aocvFMv+jmAmfhIywyoGLMTZ+fxKQ65jNyX3+c1gYTfg6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoubqDHx;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CCA606A334
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CCA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoubqDHx
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c9138f7edso21474885a.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170975; x=1797775775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
        b=ZoubqDHxQsVw/OWs/SrzjJnJx/478EZhrRO0zovcq6UEjoMqJJL16th5O+BHky3H6c
         rJFBUCv607z/Vt70Z2bZy/X6EQLpHXMEY8fvlevsWFPE026x+2Ae5xqFoXiGCdZaROBV
         a1wWmHhuCxo8qlFsG0RzUrZbkWNa360tPYVllATVbQ6uqhMlPTzD6FBHO2MQMbVDS8On
         sMxasHNi89vQ4617MKLiv9HA2XtrorzxCan3t5/YBfhJq9I1qUzlaedkUmRC/dQxR6mh
         X5HX3KqHyMY8bJy2zVcC7ULeOvMbL5zVhG5xywInUQdHFGO8xGctC8ppcryyY6dHX1N8
         TQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170975; x=1797775775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
        b=b/ruWIgfAJECGHsKM4w4fk7O/RFItE0AVHAmp3eVB7V5EDzMrucm5ZdWaSDMEeNW4y
         U2CXX07Nu3fmJtX29rJw3fZgVEIl/kXeL5XzpLzMpatN9KCVTQLXyZido5hbE9PLGqac
         Wkm1lOK/FUW/lg2UcJObRBbrUJA2yyQG/kav5hNU+kGikJXT4IFGGu0VF2XC9TX40ppg
         i4hZpqc7gbzIaNp+go59GhBPPh8qHFtuFi4MHkAQe9+B/xb/DNyBmqKyDCyRrUKkScsN
         5FKhsJGgFxJfY0Zh1Oz6fGRvxW97rx209T0ABgzpYVVgnyz3lp0+e9RoyhMA1HoJk7jg
         mAKA==
X-Forwarded-Encrypted: i=1; AL+hErFwrEXgzdlADsqKatKzHws3XKVOuNs77KFpDC+cRV8t93nKy8y+PYu7oSCRPOafB+bR/uvKMYE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jP4WAlYhvux+BRQTKFG+X1NGhBYdllJlxG/xn5z0zegD5yJ/T
	eJm137QpVZSQlNfNgY2jvuUtM1YSa/oDntOuF8XwCqXW+nd4boJ/15cG
X-Gm-Gg: AZFdTZfqbc4I4sX+KxRcTnhrwj6/p6uhQ/yK/WzbyLiBrJQMLkVKilZgFrveImDsH9p
	E+BOTMkpiM7IMV1UKzfzur8Dwt2aZfpaxsn0P4QNazUzQf4ksL1GIQAGsGxzx20L0fWhxuSTOHz
	wYNW1x3Tgt1FgZoXNGRwvg2wv7AJbeeylCEMeZPbJ/X4CnMJhfcrpH5rm8wdLuQGYUMmnBs3FqI
	eeglW+9cvPmXVCYzNaM0XuASatPEPogeRfL1qlkL5De8HXKYCRuuTt0ASfBFlk0Yjhd2G3kEwDG
	cGzSt8QuCePj8QFzSGonYnoGmHnqO3J3u1ZUYxeSQtURZVJTCwPu5Dub4sJtf0OJSzJJikv1Qi1
	waLHvZzu9sbUzwxkJd0SPsTVMlcHk+uneUhtoGcGeEOOfoNYn3LcxewjoVQT1KkaXzN7EPJYwBn
	Wm2DPGUTN+iaYqG6XBxLoK0UT6g7kRHc63YCQKzojtFLPqyZc1Sgq1r2CF+GznbrtkZ0nev7TTs
	MUpaQtvLCzzSXt9Tb2XktXvxn70C07EOqMIaiSgXAkEvpNY+nXWvVxGJWQoIMoDe524mkmKVMky
	ZPJVu8+f/vYfgafCnZCbPebXqFQBK6Iq8b4=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr710568485a.34.1797170975281;
        Sun, 13 Dec 2026 06:09:35 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2720b45asm161904785a.11.2026.12.13.06.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:09:35 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 09:05:38 -0500
Message-ID: <20261213140538.d235cdb9ec748da8@gmail.com>
In-Reply-To: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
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

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
pages match a registered shmem buffer still returns
UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
buffer index and offset in iod->addr with the server's buffer address,
while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
The server decodes a bogus buffer index: kublk fails the write with
-EINVAL when the index is invalid, or if the bogus index hits a
registered buffer, the server silently writes wrong data from that
buffer.

Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
Documentation/block/ublk.rst.

Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
Cc: stable@vger.kernel.org
Suggested-by: Ming Lei <tom.leiming@gmail.com>
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
instead of skipping it in ublk_dispatch_req(), note silent wrong-data
corruption when a bogus index hits a registered buffer, and document in
Documentation/block/ublk.rst.

 Documentation/block/ublk.rst | 4 ++++
 drivers/block/ublk_drv.c     | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index f07611b0d4..b182835fc9 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -599,6 +599,10 @@ Limitations
 - **Contiguous data only**: each I/O request's data must be contiguous
   within a single registered buffer. Scatter/gather I/O that spans
   multiple non-adjacent registered buffers cannot use the zero-copy path.
+- **No NEED_GET_DATA**: ``UBLK_F_NEED_GET_DATA`` is not supported with
+  ``UBLK_F_SHMEM_ZC`` and is cleared by ``UBLK_U_CMD_ADD_DEV``. Fallback
+  writes use the buffer passed by ``UBLK_U_IO_FETCH_REQ`` or
+  ``UBLK_U_IO_COMMIT_AND_FETCH_REQ``.
 
 Control Commands
 ~~~~~~~~~~~~~~~~
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 3ab4a5e91b..5e0ed5afb5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5030,7 +5030,7 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
 
 	/* GET_DATA isn't needed any more with USER_COPY or ZERO COPY */
 	if (ub->dev_info.flags & (UBLK_F_USER_COPY | UBLK_F_SUPPORT_ZERO_COPY |
-				UBLK_F_AUTO_BUF_REG))
+				UBLK_F_AUTO_BUF_REG | UBLK_F_SHMEM_ZC))
 		ub->dev_info.flags &= ~UBLK_F_NEED_GET_DATA;
 
 	/* UBLK_F_BATCH_IO doesn't support GET_DATA */
-- 
2.53.0
