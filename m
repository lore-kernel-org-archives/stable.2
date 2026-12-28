Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798498005;
	b=lhNwHTrYN6tqrU959VHFr1ynSbJ2GvkWhg7LieJe0TRl1InYR+eYSjK6RXtIHuvykk/J
	 4ZFgFagU8Ct1/iRqdZwNr28E1/HbYXSCo7zl8NaNEE+I4+8mKZwwtIdJUBP+YDEXGEdg9
	 fZ66MGmg0sWjNEi8De035630OiW9thsdOUV9OJoP49on5VtodvcuFiabsHQb+p4aZyauU
	 WM9xFuLmlCGYoEicmEbmKEhMqSF+M6h3HB5mGZUjiAnyJhpVpfRubSG2zME6fDHooHrLa
	 yeeaiH3sLjK9ezL8jbAJK8zGARcC+slm9qTW+hLqoF1w6cQC60iLEkC60GZrDbEfteg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XPPYik1goZubVNJLDrmTKklWkmsF9Ih76hu5pzykrZ4=;
	b=ilSOziXsKuNSSJLsBzvdzJkgsGOQtY0zxo/dZOla1kpsxM3DiMbnO9RL/czRfDIIt8mn
	 JEbf1+XjkBbG8ijZccVic2g6QFwldyJEsb8JmdrZniyfu0vx5pvK4f8k5OSso+9izkFmO
	 3jFQwaB+leSAlfzDxOYF/SmX5+b3ixAMjwXLirPxb6bhp9Zl1Qzjs2Tm6Coc6n+lbdFZS
	 vLSz6UjyR7kgiCpq6APER63NjxkPbHOWJhJ2z6XUBBE0NIEc6/9DBlHby4O3n3LWMcBFB
	 G6/MXufjBoDGxXtoQDT9QgEt8mamFaP7UIoTL/wKB9Frbv8Kdxgb/u8l0YL6Pz7Jz0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0YLCl7y;
	arc=fail smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC5D606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC5D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0YLCl7y
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so39146085e9.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:46:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798498003; cv=none;
        d=google.com; s=arc-20260327;
        b=eHfsOmgUHcvb8vxLBDBspXBIVc4ZUqWKVVRrGSEJQgh9KO3ETva+ORpVGfl02MV8+N
         MEpqtr8kh6MtNU0Zx6S9cr+t2VDqeBPzaLwz9cA273yiW16jTjyb6srpapaRVi6O4/xx
         i/GNudaov2HyUjdY1uft1dwd0L443IHi8Zzx641v/4m5ROeIMp+UqC+r7IvKvAXKo0Ab
         UXxwFVmMg7oppkcoC1Os6gMGDdEFYfh4Aa/a6FgLpZdegAyYkxtUwzaibBF+Uf1ErVy5
         fgqAePL4GjgpP+RMK7SheAltwC2+aEG44j59uf8Cw5IYQ/10PXoF7WOuOvDBZWGzNe+4
         VFEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XPPYik1goZubVNJLDrmTKklWkmsF9Ih76hu5pzykrZ4=;
        fh=HDEd/fYaTnb+hBmSnWSK8k2IRa4CFLu1QkJGr+uwaPI=;
        b=phROFSjTqqE71VMP517D6kznzaDJnUX8xLcISE+ZivTXHmQNG81xF2VHQga2CTOzlw
         1RJZx+EB3MLgBBTUuTfSb44zRHWSfgXpbaiO/YtnBLYIHN4itJCw901UxVffhQJpnKLQ
         gkiHwUC+p+1XKsBnGjSgIib1mRkDHk6jPBmVsIn3/m0jn4iZnzrhT3zaaKLgAaP3y8bQ
         eThCsjBGnC60Prv5iUCP4puX2CBuGYrQ0H9dmUoHDuJPiAV0W+wqLcIL9a0DWSojcetu
         ENRCgyAJJGvAurmTFDiMikKtGAa5A0RRfH12BZsY9Y3+I3jkdMpBTaig2gOWUbtwRENH
         xDEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498003; x=1799102803; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XPPYik1goZubVNJLDrmTKklWkmsF9Ih76hu5pzykrZ4=;
        b=B0YLCl7ywZ521OZ5UfsxJOvEA1wH6n3dr5AtbVqyJ18joG/nNUz24FErMtgkq0ODSq
         iuYfBEigq30SuXGHcGZYdjuN/VRWyJ7Jy7r/BMbHd6Nyq+3gBNwZrU0GpcZIO99vTV6t
         SJ7fGdQU/+AUovOW/dxkiYLtzOxzcSpS1ethmNpGkZM7qVeEir1WdJgA3SnulTzZLCEA
         3Ci38AisYNsr/ohcnkvK+Ca+IKSusOwDMjiFq/sukKSnGw3HyzKEjWTnGoAZCDw25rZx
         yrIhzHwkM9PbjUd88iLMYkbt97ldfXdcpOQNuhcOFXUTghSbbSJ0nlYMUAcZN7GrINSC
         1rRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498003; x=1799102803;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XPPYik1goZubVNJLDrmTKklWkmsF9Ih76hu5pzykrZ4=;
        b=CLeXgDEDVRnOkEDUvITtZ4ZIAUHI64eYdfVxhn/ta98ozU7KaLpqyNtE6E3divtQcu
         ypQ2gp19i9K7eKVIiHhFGCFncpe/GVrWdc8ixjeLHt+gLvgbTCst7eHVQy/IpuamTqEq
         2xYtwGIVyHCg685nGAIvHFspiL8+p9MzD5Xrqd/r2OFJrOu5ARLiyYFwYfUPn2OEcuXG
         1Cptslnya7Tm5IiNdpVcgr7JX8AZXOHKVfmdaDBFN6mebalnLO5xUYaeKUb3+xhPrVAI
         jjEcmHNO3tmdSbgyjl3sooK/ClNSv+s2JRHfTw1I3qf68YC7zV+lBljgKoAGDDg3bbth
         +VaQ==
X-Forwarded-Encrypted: i=1; AL+hErGOp5AjwM8Gl8mUPfqQ4tzm40Rz0wpN6wo+QCKfbR3fopfSH/lKYU2woDem87dGmSNRs88mTd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrpp0T4ib3rb4QVjlnIgQgfKTXUB8B4bdpj7u0Z9lUv4zr8NGo
	01rEDFuvM3bERZwPwjIda7paLNaaRYdLgl7KO81cPTQ/xEA6yOhbiE1itYcUpJMzpbc9TCzvEDS
	znhvZj3U8e5UpqiR21jowQjKF1XQ2AlY=
X-Gm-Gg: AZFdTZf7LhclFbHwNgDgYUKpCYG4nnhXkrGZfeXoGbfdmwPSlquK/lKbuydmqAw7jAU
	YUUQW53XCVT9Grb67YGPtqG5ttXxOgxEHfqtV6av5Waiau4P1CfpLU3PdPy4CYHOQQWkaeE5jZS
	tNE7g5EjiKlVMU0PZQxXU9SVTUN+nU9ugAWnQULDVaAGnw5oKVgKAWNnjICzd7wuNR6KdVORMlt
	25FobtT9RFBZQRBOmXRYjBmmEnWgzPB1iYy4Dfo1vO8QbEtnSdtfTRxKCOIpzBHFy2ytKO5vL4R
	vbIaRh/BIejGWuV3JupdzCsho4aElQXWKaChPhan0vcAZ4UI6QWTSUtmFQ+lqqFPZYTjgOWPtlh
	CAv9czudEi83cYNb6Ykm6njWLRJR/V3s3ScyQBXir38ezmV++tJeNH+bD6/oeFYnZL/M46CTPUl
	fa3Aq+kWrs6Cw7DDMVuIoDavRcJl6NIxZzAYbiEj1ua8j+Edwjk8fbsxJ+zohsSj5tLh4viMOxl
	iKw+Rd0YunTbCR8XMtT/VZY65Q4rr06vWh97ov2y6Icd0Y3HekFaCzrhuaWZEmK5ywpmcyBg3It
	XpgcIglgKhj5V/3LEA==
X-Received: by 2002:a05:600c:a11a:b0:4bd:7f96:5eff with SMTP id
 5b1f17b1804b1-4bdcf8914f9mr255863155e9.10.1798498003112; Mon, 28 Dec 2026
 14:46:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Azan ali <azaalijani06@gmail.com>
Date: Mon, 28 Dec 2026 17:46:31 -0500
X-Gm-Features: Aa3M54rl4sSldIBVwp8zfLbNtO-pbreSbhTBVSA8p4OpwVot7oigXKSyyr5G35M
Message-ID: <CAMr8NgqbkRi==fiVqz2FpvO=uxvcyRhBHNu1k=0fjuYCwztUnA@mail.gmail.com>
Subject: [PATCH net v3] net/sched: em_meta: reject out-of-range INT shift values
To: jiri@resnulli.us, jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, Willem de Bruijn <willemb@google.com>, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

The meta ematch stores the shift values from the userspace-supplied
header without any validation. When a packet is classified,
meta_int_apply_extras() shifts an unsigned long by that value, so a
shift of 64 or more is undefined behaviour and triggers a UBSAN
shift-out-of-bounds splat.

Reject such configurations in em_meta_change(): if either value is
of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
the invalid filter is never created. Reproduced with the syzbot C
reproducer: UBSAN splat before this change, clean run after.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Cc: stable@vger.kernel.org
Signed-off-by: yealux <azaalijani06@gmail.com>
---
Resend in plain text only: the first v3 copy was rejected by the
netdev and stable lists for containing an HTML part. No code change.

v3:
- Rebase onto latest net as requested. No code change.

v2:
- Resend with [PATCH net v2] tag so CI runs. No code change.

 net/sched/em_meta.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
index 48bdd77df..608b78c9a 100644
--- a/net/sched/em_meta.c
+++ b/net/sched/em_meta.c
@@ -936,6 +936,11 @@ static int em_meta_change(struct net *net, void
*data, int len,
  memcpy(&meta->lvalue.hdr, &hdr->left, sizeof(hdr->left));
  memcpy(&meta->rvalue.hdr, &hdr->right, sizeof(hdr->right));

+ if (meta_type(&meta->lvalue) == TCF_META_TYPE_INT &&
+    (meta->lvalue.hdr.shift >= BITS_PER_LONG ||
+     meta->rvalue.hdr.shift >= BITS_PER_LONG))
+ goto errout;
+
  if (!meta_is_supported(&meta->lvalue) ||
     !meta_is_supported(&meta->rvalue)) {
  err = -EOPNOTSUPP;
-- 
2.56.0
