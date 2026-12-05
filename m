Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490837;
	b=xzaZWf8v6r/ywAG+S1qwN7/5tU7TTPzEv+52C7FgKJzdWzNjLA/O534Xvtzkuu/c936W
	 EhGYB3t6V7jCsj8aoE0/v2jGBQWEvOSHhkIPtt7luyaBjFunPG4AgAMXDptwlQo4gfME0
	 FcTCZ8N40wXgSuonphbYVTHrv/sSUeON1o6jXsQg2R68VR5URjntxHd0bQm9tM3QRbln3
	 rmBpOfE+Ajjv715ode1JFIyDmowvIDk/Np83WLs/ocCZ/2cItK5gcUiMz/xx9GGDVJi7l
	 K+YCpfFEFUQwb22FmI5+GGoNV7eIN/ZYn7R9+H7DEjG85qBHQ8Nb6GprAuzE8yYCpBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:MIME-Version:
	 X-Received:Received:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rEL1B/QLP36U+bdb3FkzjotubtwJRp8mMZ++50pZ7Bg=;
	b=evde4K6h/FcKOt4HqibuKUoNCX6o7MdA7anDEqAH/c7PC3/HktytcCQ0fpj8PG7WQUIb
	 jJaKtVS2W7dSQmy0SiAQfj2z7ITDrGjpKlk5pHEMAtTsQRyCkaa11pGj6bxeXEu1vPwG/
	 0Pjc/L7DOgEebDo1TwEGpMYQZxQT/nVbt6OinJxZlsEh9GKHxzRPS8ob9oOx/wTMbqNsB
	 JH8ykdIm1Na6V2n9ycg7dTae8xTJFDyUYsS5oCb/gCQmOtFjvGOds4GqQZM1j946VAxAn
	 1EnZe0xY15DOoowz+x8lQGRYTfGc6c5pwPzvvNnaT5VpOuPxYcyHDcxe08vSaGxz26g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1JdCXUo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE68606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 17:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1JdCXUo
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1188762f8f.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 09:13:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796490835; cv=none;
        d=google.com; s=arc-20260327;
        b=CkUqFv4hvry97GeeUofErEoJNZLVMdvzpSD5biSq8zMQSRCRk+XdARMO1rNkHnx4B6
         M4TIe0NdowfGL90DtwwquoOdAnEcrgVYFJTX/DhFwVPJxALwZ43i8a/TKCGPvn3/0PV4
         MfMH++2J2MqPcdxObhAipE5ycAASjTLJNZtHKcZ5BQeP4qBffvDlvvgHujCUlXu0Eulj
         l8BoyF/pOsOhx7Q68eY3c/FdHXw4MgzHDxEMPTsEUTehjnC3ZNdh4lVcBTWudQWd4naF
         XhgwvGAFzYImXW1LQQUJ1Q1JV8mIwFxMgXPEr4uHmwZ3aireXUPZGZZFkRpTl7T7Dd0I
         hVzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rEL1B/QLP36U+bdb3FkzjotubtwJRp8mMZ++50pZ7Bg=;
        fh=4WislLCmTtlhRA7PlITiblpu9SDgySq0BT7w5IShqTI=;
        b=NN+0A0Sv6Sgi5JV3lk4tjyhnXjur40cHaLeTO/k/mH4y038bjswGvVArD03wwef0wm
         wnt6dK4TXdjWI5souxTYPGHZdTVv9YTu08c7Xe6xiUbfBxuD1k2m4ZWAi4blgd49nyGo
         256qw+NFSfJiFsPWQDX+7EJpLRLl60iZgg0Yxnm/CzroDDRP79h2EnnexNVlio+nATLx
         n8GUHZRZhibuBB+yCjNs/35Y6wL41IrjXk/i1im6BA1CQTlijguhWTcfmdB1InjV7z/f
         okkUUbqp8dxfHDeAfoRA5vGobc0cOcaQBYxAV+nPIEqxfNuZRUjlPHG27f8YllFze4c8
         M/rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490835; x=1797095635; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEL1B/QLP36U+bdb3FkzjotubtwJRp8mMZ++50pZ7Bg=;
        b=L1JdCXUoaVvzVvSxoF8Log7F+hNv/17oP2cJ8kMVdd0Df8kcyBue6Bn5T0PLAU/U5E
         5g7muhkGz729rbm1yimyhFFM2mRMq1EM31ShHuzhPzGUbtOG7SizZvjPor9+J/I8uj7Y
         WZJIATVLNRmMG0sIpKTeyIPTPgrOXfbwc+LJ1Yk2U7SGyF06032haa83T/Xc8ncbdnyF
         o4MkjyVlkpxKPjpGa7UEdWw8GGf9MrNecGMpFeLXg4RK5R2jT6c1SD0OLvzbIJ4wWx38
         HA/WDmhfmXZawCnI960Zy3jo//h5Qs9EZsD95AuOcm1vuEqCkCtUliCdhZ/pa7r3ioz0
         Xk6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490835; x=1797095635;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rEL1B/QLP36U+bdb3FkzjotubtwJRp8mMZ++50pZ7Bg=;
        b=Ip5bsVRA8A2MopjlcQtDQzWPGJoXp7YJOzXExlEK47tyXXRe9vUcC8C8FqtlKtarlS
         gesJyabPwltTrYQ8tjkRErt+9C8xp8JWVXNTvFnTyTWbv5wmWnYD7PV4nW/lrPH8iPcl
         lhiN/UytW30n8cJnhv3RBDR9K12pJRkLiIqKxtScv5WhYBKnhGChTDpeN0GyQ5gGvCRi
         LhcHYuZs10qY+HUPmlZL9BelKqaFJDKYLKWiWZo+Yt3RulDZ+5QsXyZQYjKUk9k1+Ytq
         Zb6RPVD1BmJq4eZbxyKSZuvXGXqViHJhtkzR8opYOJO8w14+j+Xbx1N2THlDTSTOekoS
         oD5A==
X-Forwarded-Encrypted: i=1; AL+hErHJk+7K8yoJs31f+Gk2CNEvgEGQnd9ojS6CgpUu6ma/QTTSkS4ekLresIk0Wv2UckC2Fonm7ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkMh5/0T/jz2hEkp/RkghZ9eHJMCB1Gq6QAKoNWGtGXujlPI29
	ky4hGbZ5enB/bBapf84liYI295R2rRR+KfA1uxureQ9mwyZPKsmjdUgDkk4bzrcV4ab9+Pzs2DL
	R9+lxuKcgkyZUaRgPsGtXgq98W6sTCIM=
X-Gm-Gg: AZFdTZfxdES7AW5glx4lNAYIt6DM4++bCXQrIjAvuBFhh4gufizx7ZeRDlm+o/HHn+n
	y8e66l8arYiDLhejBMw0m0vjSjjYD26Et+Q92HJAPj+lEueAgGTVQTir19Y8jA0wjXyFiAOZTyT
	7L7XBjzjvrUErIZlYcH9M1A6PA/JVCHnnZEhcJl6dWpckaC0IR1XHACfwpQip0J3OcE+OwJRAcH
	E52zbxqA/uiu6yN5XhPQu9a84FHaFlTGpfHKeeQoc8IouJcB+YQrSO1k5HclhIWG0TSFLDYD571
	rvmWxKBYX+uCjEvprTHVEmfnWDUO3yCaIEO9DG8McGZ0qEuPj2AfYJvH6o0JIMtTEBXCBrwG8n9
	9JW9KU6rSLWUGmohNdSYuo+ESPUlJ78Cn1mGzeMqYa4J8NDqtOR9DcuLMTGa72Ibf2JL6UUtZTR
	mi6WDFF5U93jpW0+ssVZ0RE7imHKobzzYmatICwsnOBSZ8VVVGZa9OngJu8kD9KOa1JXN9uv9O6
	cG4+AK8vuBZI1ClG+nQMrR+Gpai0tlOy6FoiVKjCxL+fX04j3w=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6000:24c9:b0:4bf:2f54:8389 with SMTP id
 ffacd0b85a97d-4d1e8dbcdf6mr13504786f8f.9.1796490835383; Sat, 05 Dec 2026
 09:13:55 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 12:13:54 -0500
From: yealux <azaalijani06@gmail.com>
Date: Sat, 5 Dec 2026 12:13:54 -0500
X-Gm-Features: Aa3M54q9yLVOrgRqrx4vE8O8R7YH_BYzxf55JK5sj_v2m-43Cmron-e8Wev5ZLI
Message-ID: <CAMr8Ngr05M4bD_PbgLRYBNAkS2VAK8uYv7J3VBXj+BEdyS99fw@mail.gmail.com>
Subject: [PATCH] net/sched: em_meta: reject out-of-range INT shift values
To: jhs@mojatatu.com, jiri@resnulli.us
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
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

+	if (meta_type(&meta->lvalue) == TCF_META_TYPE_INT &&
+	    (meta->lvalue.hdr.shift >= BITS_PER_LONG ||
+	     meta->rvalue.hdr.shift >= BITS_PER_LONG))
+		goto errout;
+
 	if (!meta_is_supported(&meta->lvalue) ||
 	    !meta_is_supported(&meta->rvalue)) {
 		err = -EOPNOTSUPP;
-- 
2.56.0
