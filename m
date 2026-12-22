Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947506;
	b=o1SdnNuOl04WZAn3y3ZrJxYEO5UrrL5grJd9vIFkW+D68PBCf+vCda+eVdIrqJQXvH6o
	 eBYRn7rqk8UhtF5Fcqf7VYMoQ5nB4Nh7lVUzAQsDEnhue4fc7qdBX42EaAGrZbkXOZG7D
	 TIV5Gt6qoPNgY7BEJnkxA1TZdQfd1z10ENXDeG/Y2wG/fQn3BbQ6e2Dd2LKoJWxVrzY5z
	 vSCrzaZG9CcKxr/nLE+r3b3t30Os9GU4kmcxlgwQ8gcpNDGapWEt7KcPYs/aEEljafR1C
	 8HZPENZeeh+WlSmXoe10Y1xgEULB1C13kNSA1zn57VKG5WNmpjP2+1L7Pr/qr0/7ESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=P+Fs/DsWw4JD+OODTd0w+duzbpAqfNWm3iTOdosRrQQ=;
	b=mkIQ4glpfXBnTcNnR7hnpXnH6EPFDD2T46fVYUl5wSCpQmvNl8WfCTLJcA0eFWrV1/O0
	 LN2/LVd5wqDQC4FNm4XQ+YYkR2DgTZAOvqxX+q2Rq+Znb8gPLs5Dxs4QLMvXsbaAPYK98
	 5FksZbDvoguWEnNIatzo5MXzKadLFGZWhuIRfDbz/FxIBgQbFkz/BrLkK/R1LwQVQWT7z
	 fCpe7L96r10lA0YRdlUF81rnU5TfnKXSkd1I6/8h2E0R+xOBui3YpdYmhmJ856G7dNalt
	 9CO5fgnfV7l+kzOxbsHGryGPchyAiD3S8w6HtwM3G2ONJ1U48DXRa33iVM9FqQu/4YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ec6E9Ru/";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70630606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70630606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec6E9Ru/
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so305285a91.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947506; x=1798552306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P+Fs/DsWw4JD+OODTd0w+duzbpAqfNWm3iTOdosRrQQ=;
        b=Ec6E9Ru/gcWguPnLQ5DHLDlzmQPqAZuJnMF3j1AsDjiPG9F2txct0RiJ48RoYbbLB7
         bsZAIbgS4tWFJSY5ABKRmY8vfQoOuc4miwt0RFtrss7juMlD+ezMcRpDXi9Vf8FUjV25
         jpSzBLkn1RTLuvV2aCFi8QonLPJV11JJlGRqOTxRPxLFNhHaOJ1U3oZyvqWJlAHldwKO
         GJg4d5fmU5DTFTAUKFUIgzaKnRXkV6mUuKCFR7DdrlSPBwUELkRouO9hmIT2+lFjdCW9
         8/cLQudvWJqaOnC+AjEhYPmIQQnmUpCMleOENfZcawNiLCva+vLBgkgff9T0Zr+rFASf
         BPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947506; x=1798552306;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+Fs/DsWw4JD+OODTd0w+duzbpAqfNWm3iTOdosRrQQ=;
        b=z7waD+3RRfeklkMMi8O5aysmGYced+CokZXZBVssPPJofAK7dnOLFd+lYXc99OLKzy
         Nm5pICqYP38Af+lGt523Dm5idNOziszsdOOxJ/Jr4BK/yi1pnTh4uyfJJT3dgxzr80Tz
         bGWfFA2RKTmzFMvKyLmBCCZXojrI6F6y/zASc9psSktTJCzj9MPjFI+UbR5z9RxJOrJ/
         bnD0wBURRxWhVe+gr2wcE872ZWbVaDODPEtGQ5dj29gpcyaZH+RyJQSwJslRNbVPOi2+
         5XAR44t0cmHPqgbLUqrkyg2Ig/5uI9ViC5SnXrwLB85RqloPKVJPNYIEnfz7CWUArIO0
         11cg==
X-Forwarded-Encrypted: i=1; AL+hErHCQ9L8b1xD1CN38PJb7zcKzK4YoXXfa5vabP9PzUKCjjX3Qor9qt4XtnE3OuTOxuj2x/dJldQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKu+3juSwzYPcRazEpujxO2MbZQsPHkZQfv2Rw0ZLBMk0zDWvD
	jP3PIbDLzl5lz2ERorYY1qLEV3Y+G8XXbQr/jL9HIgT8btABI2rU5YCM
X-Gm-Gg: AZFdTZfj61bzTo0aYlRWJds33BfV6FBvDKQagDfO6eEwYRgaOrED7gSpimwkbdyq9zs
	PaqXJud2ROFaKYReC5wOEs7hNfcFBZXGmsn2UvpZnlGuJMXKBTfbVGY/Kq88etkG98KrEn0Uj2R
	tOt1mI/tNBB2U+Ccb3MQQu/4MIHIYll69B3AKJ7FLaAWnlJnrhjcpSEaWuZmEkPzmtFDrYwEQVG
	0XQ1Y2wdRkUTo6q4rr/rT8nGL3y1m1BbGum28ChwYQ3o7thjneXynCmQY1Ud0YO6zeSxnGDNDa2
	uSiCYm/cXGM/cGZjUxUQvxDsERom6ELN28OaqH5/qOBzap0tgQPjmD6QY9ewQMZMso4kpEnbX7E
	ofry1H4vp/0lTe+CbGBHB051gJegSaUoHZ4pqOGOsQw9YQaEPRPDHFTZS0c+Z5/UeD/ANMmjwtC
	M+HGj6aj2iolgxvj3tnxnZ02MUPmqOPC30s+FUxoU5HetRtGeOH6+Z+e8YSQSyDAnZd6MFsa0zY
	xjc4bg8fxAQ6aYQXRDplpIBPXg/XUK1aDO5GSvtQVdow25n03+IIVKJ9uE5fYmdwquQjMu0IJTE
	tDzEOkUmHQmdCPCvblCpg6+FDEZUEOmp6baebH5pYRO52s1gMMIQSZi4Ywspzp4wJrzHCL2y0OV
	5S+bAo93oQEJU1O3vGEgmUnljIC/2zwJDG++RYkmNmgHKic1F3sxEYh0=
X-Received: by 2002:a17:90b:33c9:b0:3bb:730b:45bb with SMTP id 98e67ed59e1d1-3bbbb499e85mr1863158a91.39.1797947505595;
        Tue, 22 Dec 2026 05:51:45 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9193220a91.3.2026.12.22.05.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:51:45 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: Hyeonwoo So <sid753855@gmail.com>,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v8 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 22:51:12 +0900
Message-ID: <20261222135132.511-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=46TFzM5-iHQn3+iYqQ@mail.gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com> <CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=46TFzM5-iHQn3+iYqQ@mail.gmail.com>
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

Hi Namjae,

Thank you for the review.  I have addressed all three points in v9:

> Could you pass a strip_nfs_mode flag down from set_info_sec() and
> set it only for type_check && !posix_open?

Done.  parse_dacl() now takes a strip_nfs_mode parameter instead of
posix_open.  set_info_sec() passes type_check && !posix_open, so
stripping is limited to non-POSIX CREATE and does not affect SET_INFO.

> parse_dacl() used to skip building POSIX ACLs once it saw a mode
> ACE.  Now it can build them from the remaining ACEs even if the
> client only requested OWNER_SECINFO.

With strip_nfs_mode only set on the CREATE path, the SET_INFO path
(type_check=false) passes strip_nfs_mode=false and behaves exactly
as before.

> If the mode ACE was the only information in the SD, could we return
> -ENOENT to smb2_open() before removing any ACLs so it takes the
> usual inheritance path?

Done.  When stripping removes all ACEs, parse_dacl() now clears
cf_posix_mode and returns -ENOENT, so smb2_open() takes the
inheritance path.

If there are any remaining issues, I am happy to revise further.
