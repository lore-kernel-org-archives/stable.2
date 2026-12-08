Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.60.190
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796724613;
	b=aE7ByJH3IgIeFjILg6PC1QpSlY6krUu5jz6apYe3Db/IqXakvL4ywt4rApUJEcs64Hlb
	 gLZgC4lyeKZFCdWvxC3GRRXVZ0Gc53g87ijdscKh/zNGcXg4+R+6VNKHPKkYHCp3iV76t
	 +FxwR7haV0QdHyDgx3jWRQhq16AAVWmI6pqMWZevlZfnDb9twP8JCQWVo+M/jf6kXKdpS
	 1B6VP8XTPornUoJ6SXwjRlW9pw1udcNkYuq8zcmDs7FJ6QBtVbk2lFSy5SwIbKB3jGQAh
	 GSHiVzMrzMWRwMx6aIp+GsGOUGHDv1nlgKEU8FoyTjsSfY6voEgr+0FIBPH1/CPcB3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724613;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
	b=ZzhFU2Hs9KxmFnfz8vDvWxKWPynvvhL7Lm1GB0nDJ6ir6cWCJEqaFn0XjfsFwz82BSJx
	 8LuKF77dX8hVA1DXkNo6O8CqPui3HWNOS1nLhQFr3dzDufSXG+0yTR6AVO1ss4gXN6Tln
	 tSfev+nsG7QprrE5BaP4QQs2Iz+3W57D5Q4fx9ZHTNlQ9SYXiRvLESsK8CCn7anEKReT/
	 Y1GDRnd19L1xqVzfGoeZDdI+5G6FnGC7pc/NLSUEayOFpzFrsuguvZwzXYgHTdkySjrz4
	 9YGsWu4/ds8N2iccHSAKVYwMHloxpX3mYPkwEUIomsptz0xn1oVzdAlDC/whCY/kKkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lycorp.co.jp;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=nqZdhMcm;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b="a+6ENrL/";
	arc=fail smtp.remote-ip=116.50.60.190
Received: from cluster-r.mailcontrol.com (cluster-r.mailcontrol.com [116.50.60.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3610A606A336
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3610A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=nqZdhMcm;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=a+6ENrL/
Received: (from mailcontrol@localhost)
	by rly01r.srv.mailcontrol.com (MailControl) with ESMTP id 6B8AA3vv3468401
	for stable@vger.kernel.org; Tue, 8 Dec 2026 10:10:03 GMT
Received: from rly01r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8A9u6S3465838
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Tue, 08 Dec 2026 10:10:03 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly01r.srv.mailcontrol.com (MailControl) id 6B8A9u9p3465827
	for stable@vger.kernel.org; Tue, 8 Dec 2026 10:09:56 GMT
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by [10.82.0.111] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8A9sBp3465517
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Tue, 08 Dec 2026 10:09:56 +0000 (UTC)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f052777c7cso63364525ad.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:09:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724594; cv=none;
        d=google.com; s=arc-20260327;
        b=ESEMYcE6++6oHcCW54DmXrfegdmyrten/29ukHbd35PUTSWl+ljcoJR1f52M9LIHW6
         7odgZDRB89H8LLjggGTgQ+FO8Q4E/UiQsUWxzf50r8Z3FiIAk3I9bO5VE2yHcVrxhWh1
         GissRpbf77+ZJFm5XwiQk6bjEQP/s2FAFTnyYQNwQrezJLtNgWm5dZpXdPvSRBcQShft
         aSrPtkEgjcxT+J+DaLQuPcB0W5uXxXCaALPJpvAIiS2cK3bmoJG+qeN7eQMclC1C+H2D
         UYW4z/xwF5dKH8AiQplWFT+YLvG3mQsmOc3igpxEwjuNqbf34C/7eOWuRkbVNbRLAqU9
         oSaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        fh=1s009/ltMAd0jc3z/RBtv/19nkMExhzGe6c/lwH03HQ=;
        b=Uakelbs/45vpKKB/+LwOKy0h5ZlQVSI4gZAv0woqOMol25GR/8k1dv8gczB81bNfky
         jlK89Bjxsb9AWgMkzqFdM7EU1lU3VnfhGorgsZ3wuETZUwzkw+AZUrlcvF7TIhTxRV1M
         GJ3/uwvHrf7cu2NspmjwqjGQSIK/wkdG75un5e3Y7rkUcz57NBhg8Bvs9PCEfSfvnYjk
         aXRSCtWiGo0KXIFBZJLkfsZbp5HAm/Srkjn+ZAule4GiXaP/zz1Bzj5qdZfOEcE7O1+T
         Sl+DJYUL9rJ+7RhDO2A9yJPoaYiUq6ppfO4qRBQupj4T3ICsUxDQyBAKxNiz7NzkREx7
         bBnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796724594; x=1797329394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        b=nqZdhMcmDNVkogwcjrRsc+u9SxTPrys/uV1c27O84G3p9nftWIQsLZb8fEL1GUA5hz
         9Dd9/BmAt4kgIgyYCzajOpmKr4+53DV5aDWI0ntehMsbvLkBtKuE/BqwlvD8DwrDr2fO
         N8fLp6dq7zDOjp4LGCWioHK6+3zyQNzjcO8x6+SZYfMByD0jkBHA2l2fsebTKzAuu95s
         8XtSaYhJ+oZHiMCnjIkClXiYLyAkbUJOHKkbW730Fmriis046VPgnAvkYSA03l+fq6Zv
         mHJHLxn6K8/5yDWMD2ZG8JXtOSvyLm6IEPNGsPC0EhJK40F0pxxyIuXKjnCS5hiL8/hz
         JlBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724594; x=1797329394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        b=BRB94KsbWJt7nX3lvz+bnmqn8nal96QnNd3wpJ9Vud3zIdD2x/v0fClqATEsA5v2t5
         Gh5ce+q34PYjBsbYLKYVEL0PjHgT6CMxjdhWkg7OGNSpLWwW8ES0UtpQ0lDMWPXWKOKo
         EPIfIeGjTVfZzAMaQbBUhhMkIAajK7PbGmwK3tHas9HByNPF9jCAU5eKlwMcBA+dkvoA
         NqTZzcdVJ/CtmrUyzVzxQV5M1Oky3Fpjf9UMLJPn9Ng5MG3OZ+GWW7FNWvDIs3YbLQAV
         2nwKQEgm9mYYEujn3Rt56tLeoWQJTEyyDsB4HwZEWwRbCavwj2oCgcdcwyFU4CPF3DIv
         P9/A==
X-Forwarded-Encrypted: i=1; AL+hErEyztmoJcJITtKWfDByPu8OXDS+UMUe18WY3NwtLMa9d4lssv5obsOb5UyBetsN32sZCO1MNQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGad5D4tU3oxFvBSjw/LKNhSd1LWxwfwe4AxJzLhegCFeUJusxW
	YhM6UvpWus4hyAk7f/PDYg0QJpJ9wFk0ZeomkAJcDqPh0unTAlZd6k4fhxpDn3kl9FZlGtlxgAj
	Ep8TBPQ2FVHFfH8jqPW0gXh+4tIlF8EiBCwapRBWdi3RczCaSb7cGCNGvs8E6vjq8g3WdNvVYUs
	2uOjuL+jQqj2nfhhq3/yz3rYYyYsRMQrdpOi4yu5g6Gpo7GMfoteBfI7FqCyY=
X-Gm-Gg: AZFdTZdr503uOvLRe0JgN5n7Q1+YvBtL5qEu6s0SAeS6SaxY4mJ4L19Wryu1wpBVdOh
	Ip0I2wUSm2arVWs3YhPXHw+YF1R3PDNVuKTkey0YDpd1M+LizAIWjq4S4uNiU4gKsVW93FgNVdo
	TsGy8RkIwhySixvLXmOVFw1nbOz0la8EJwpFrIDgRwCoetWNZOAeCnvKXHKa0=
X-Received: by 2002:a17:903:32d0:b0:2ed:379:1596 with SMTP id d9443c01a7336-2f1ba131cafmr145342995ad.19.1796724593952;
        Tue, 08 Dec 2026 02:09:53 -0800 (PST)
X-Received: by 2002:a17:903:32d0:b0:2ed:379:1596 with SMTP id
 d9443c01a7336-2f1ba131cafmr145342675ad.19.1796724593581; Tue, 08 Dec 2026
 02:09:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
 <20261207102116.70518-2-kenta.akagi@linecorp.com> <20261208091643.GC1483@lst.de>
In-Reply-To: <20261208091643.GC1483@lst.de>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Tue, 8 Dec 2026 19:09:42 +0900
X-Gm-Features: Aa3M54o0AcbSVnRGOLh0yI7ZCjBWCqgnbhtnIXvgxtYpx8AecNongYIbsAoGO_s
Message-ID: <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
        mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjcyNDYwMzpGUEtleTEucHJpdjqabzU5GRxKBe9/f+l8yYJR8IwbiaTRjgLBYpdOAV4PEHStCdEtFISCorTHHKMkknjZhL/wnzdYJgfCZ0Eh+EbPsRtrrwdZaODQYFjzQ57Z5ksaLWl1QdO1mDaKpfnhVpYv0Rdri3lzqqoLjmRXq60qZeiSM/zBkFzJZ/59o+Pn/5NZnma2TUL+3MRbKy5rQadtuIiERtsL3JSrdXLnlHZ5bz3r2W7L+3wp0cy0jtpqoST4ZH9pKTnOn/axB18hexM8WlG+H5JwnPnVpQQpy58+AR3bOn2JIGOTqFl4PhkqhxOEVaHNKCnkX5QVY+3DKnk5uWUbPhU4F0mx2x2WBmMt
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.199
X-Mailcontrol-Refers-To: 6B8A9u6S3465838
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type:content-transfer-encoding; s=fpkey82084-1; bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=; b=a+6ENrL/h8KQ1hS0jIKKXpnEKfBPOg4y/ka1PL1FEleyT3ecA+lPg6nza/1HrvseQQRyKSf56q4Ijv0U5lK/SeW3IWoQWjkXPWZhdFCbsgEzYoDvd8Lbvv23MbzqvgvS8cwMU75DOP0mK1KX3loJfDr5ubUBbCGjYghYOI0Szquy9KYObZd3iL5Wm5xmkC+D0PSbJNWQCBwQ+B1pu5ImhS1a+foOKbBp/+zz/1PlfftEP3N98BobVHiXElq2TmHliSr6IMivFrg43M5OmXGR/EJcZZWg7P4JSdKgrtofhCPz1BEqUNAtLuhp3yF6hLFxaYFjePWRNtYVOwFZmzSzAQ==

2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 18:16 Christoph Hellwig <hch@=
lst.de>:
...
> Can we please calculate the NVMET_TCP_MAX_MDTS based off
> NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
> the same value based on your commit message?
>

Got it, so you mean something like this:
+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+ int page_shift =3D NVME_CAP_MPSMIN(ctrl->cap) + 12;
+ return ilog2(NVMET_TCP_MAXH2CDATA) - page_shift;
+}

Or would something like this be preferable?
+#define NVMET_TCP_MAX_MDTS     (const_ilog2(NVMET_TCP_MAXH2CDATA) -
12)  /* 4 MiB with CAP.MPSMIN =3D=3D 0 */

I'll also add a comment.

thanks,
akagi
