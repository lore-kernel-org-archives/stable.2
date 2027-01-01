Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793984;
	b=d0ec0r3Z501t85ZhjddP6O0B2K6BdCSDjQbw9s2x2Nvo3Z+SrmoPPv2hbyEzxDBp8tJa
	 5JrCLUev2mL7LFtYBwngraN2ZkD4+qnfax6wlxy8tLc1haF5xGcdk0dt6eEmtoJ0xFWIS
	 MTCZjInGzmxUVsimdoZUUZS5VD7OwxmVTcJqbbhKt27y4qHiaUGADBe/yCe4qXUHpYDvh
	 5UlPlxVPcvKw++sqSMwTKii1u4OukWffn+Sy/7AXutoMKVjS0uBg0YXpNRfIhtWYvVOnJ
	 Egit94fjc8sXLWLYFjteyfEj3nh+Chu//cEV+ZPjtKcASIM7T8y2/+65FpucUJhrQQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BCYfXTI+3G1PTgLZutB0patm7xf66jb4NbtR7pWFX+k=;
	b=qun2nw5uMywV8gNRa1bweH7QHHlOFahBkIPG8v3/ubh3oJ29+B10SX6e5wfJQf4+tAwQ
	 ylUYUdC7l5C0vQ58eJmO/L7nwpNqGISbMQnUJXHrI2iDYztJbNV5ZnYnZ7ZdQk2bDZDfT
	 XjyHFNaTPRFJf8oMV84ydcE8WeOpI3vX13E+BGpR6gasiyKkZSq2D4ILzAgoKqcwTMvWE
	 dIC5MXTCHFVfn+hswAb+JxLkmgezoYfC7pf5uljuYdBWEWkjkVQxOe0nvzko20N4KE0tl
	 oig5WXvRU8a90J3yUIAri/FzmJEOr/Tmw+HNn28klzoJ2/T9b27Ik4N+vhgpbAJk6mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MstU7Q7F;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C854606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C854606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MstU7Q7F
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so11521553eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793983; x=1799398783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCYfXTI+3G1PTgLZutB0patm7xf66jb4NbtR7pWFX+k=;
        b=MstU7Q7FFfCbFA7LcJKiRcn8CRn0rnUC6KVGz5VgQ/V6nv5MThuj2kJZfqgq32kKZS
         IVqS0z8wZxHVgt4LzCpsPBE3SSEkXyDhBqAz2z2niJ4XfqCb6bdbOKw3fKo23uf4BrDl
         Wjr0NzxvKw/9HFhk/nyQBZ5YyiVT9LYPX2j7CsrNrQDLUGMxuCXLwM5adaFu+r+A8yx/
         BpqElHCc/ni7e1I8KzxueRVZ8Of2gitB1h8dnff6UB8mgTZ9+S5rGe+DfY/A4xxULDX5
         w64oX6AByrbECwYw8HsklGEGQxpHQML3cUdPXYoVFH/D6Do7D+DczqE/Y7sa+q7QibLv
         Ovjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793983; x=1799398783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCYfXTI+3G1PTgLZutB0patm7xf66jb4NbtR7pWFX+k=;
        b=MCEDB+hUxYvHYI2ybQc52ZicCMi+te/qbb+Nk1WFvTUKWvX7GbAA7yMD7cgfUikXdR
         6zVlZRmab7aUIW8s0o3qJtIxPGuI9KFxF/MoVxk8DHm6iO6dtC5k0Oi6+azNT+Wa2HZU
         94K/44XvPzS5OgfhGaJ6+h/c1Me6mFVesyez0sEwf/Q0W3Qe4Opyz/Q4ulkHMY+vjl6h
         /GePQ2dFhYXzQM/pB1t27MyqetqY2ifDgWm54P2K1Zdpu+oGjxw/ZTe12K9uBfLvysVt
         btluiVNEPEyiI918Xmnw9Mt75XF6R1nQPasr2wlNhDbh8jRghVIZEPFkZ0y7SxsXNll3
         geSg==
X-Gm-Message-State: AB4q+uF6zjpE8c9TmZrwPJqxCvI4WxAi5DwJYo0RlQsz0A+DCn0L+WS2
	r3nx947QDafpghLlWrGR/iCOdl66CG9YPFHyhLP0n1yX5o7Iq3udOCXaSDhmgMiA0vE=
X-Gm-Gg: AZFdTZeeutoYEHq7c01HbAu45N6YCh2F75A6rBVoIZLEDXloDZzwjRV5SOJeIB1lvu4
	GCsYrdPi/wiAXt4ckJ9+Yr4WBiALgvfUsjSowSdQUCL4rLz81JQAxt67rssJ+IAXjWGUu3m1MPG
	5vV3wK7luBlx2Xy5f76gyGoLywM8axlr+Xpt8gRgWz6UFvih62R74VwStInMFBwSNDQ1KtPCKL1
	dpJCNmttlfktwg7SmweR2DZ5u2DoagxEMmvdpUTGrUKLf3lpiv1d9ZYdpTpbTGEuR9TtYjZtXCN
	u4K5EdAll5JUYXXhnK0cCigH1ohT/+FgBS7jcD5SLbB+A6jt6shbQKf30CnLj55HS8TCRiLDdGV
	5RGBrGnqHBOnMp9Zx5Q0d6RFt2ZQEbfRLbHZis2sI/8BGA30TVI9TwHGXGIAeOupFKdSeTfSr9n
	q1nPPQjKzu3oV8002EeO6E7Qtlvtj8Drr/F58EAVccQ/KKo/j5yUriKEW7CcV+yEUiV4IeMNxFU
	Zin61OXGH0wtBtfAFc+HzlgMvLMWO8b5LmLaZe6FkBj5//LjO+cG1UvhMT4TJxER/yCAA0YCiFf
	27tOatefec764R4TMxFWakH1k5RmMBkihu3jrCR2sCSumcueVHXXBv2VolB5QLjhad+64yJVD5X
	fdRJLviap0yPDUHIm5a6OicN53fSXtk0Q/gy7G1J8GgM=
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr48191995eec.15.1798793983380;
        Fri, 01 Jan 2027 00:59:43 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm4074623eec.24.2027.01.01.00.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:59:43 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.6.y] ksmbd: refuse encrypted messages that are not SMB2 requests
Date: Fri,  1 Jan 2027 00:59:16 -0800
Message-ID: <20270101085917.24795-3-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

ksmbd_verify_smb_message() accepts a message that starts with an SMB1
NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
connection that is already negotiated, ksmbd_init_smb_server() refuses
such a message, but it only sees the outer header. If the SMB1 header is
inside an encrypted message, nothing refuses it after decryption. The
request is then dispatched as an SMB2 request, although its offsets and
lengths were never checked against the size of the message. The command
handlers rely on that check and read past the request buffer.

Close the connection unless the decrypted payload is a complete SMB2
request.

This is a partial backport. Upstream got the check in
commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
whose changelog does not mention this problem. The rest of that commit
extends SMB2 compression, which this tree does not support.

The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
use-after-free during request decompression") is not needed for this
backport. It fixes the part that replaces the request buffer, which is not
taken here.

An AI tool was used to help test and make this patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Tested on 6.6.167 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 2f5c0e4..c361373 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
