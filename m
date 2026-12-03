Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269455;
	b=p/7FmLClfHI85loSJ34xFJ8hjI7pfTsrn82dbEvf1ynzdSjkQKoOTDF/BwAAelSNqRFy
	 ZG+zXCDUedc9Vy8kqSNzsnsdw6Yf5hnOZrlRTf7rCMVD0El3aONHgmCaobP7S6ytr99R8
	 Rv5NfDpgAhO5h5kA1hy5TVE7e46NT0WCCPeUD5EyfKVFhd1DfkagTsiL2zxOZoyh+IhVv
	 QpgxYuPY43vNLH+zUlASlUC83ND6v7YJ5AiJcD66xyMROSzvvEe9E+g+BB1Uk0sRwc1FL
	 8g8Irh1mtma7Ckqu8okUSkuO3f5OGNMh5/zj5lMkfBOPxiO3OhKp3o2/8oCoHI3avPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=sb1azQpr1q6o1NSjpdjznnMGXRIRoQNpp6NFvhGx00c=;
	b=0hVSmBTvDxE+oCYpj4Eoa+NPrNQK7/oTiroOrqitkh0i56zPxm7yG6sLagSX0UeJzmmj
	 8BP2O3G42DrKTfLt0INbtS1S9SFkRzDOAgXSiKby8TWF75ZIxU9SS8nw2uBL0DMsTBNGc
	 WgMWaxlGqAMvUBpKRlmeLLCpMvQ00x7OYJ/L95O2ALMOgWx8yn6DViyls4neWHN6ovFgU
	 e5MXS2nJpgXwFTn/iSqE5w1lirWIb30WE8itzLha2YMnXhqW7BUyjrnLaegXZC1DF4j2B
	 ybIAS0Q3YSVQxErWt/L+iL8+UOyjo7g05M0dS34ifux+m+cLdha2ybw3dOjuJiwRDVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fR4OULus;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A17606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 03:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fR4OULus
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a05b210703so6568558b3a.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 19:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269454; x=1796874254; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sb1azQpr1q6o1NSjpdjznnMGXRIRoQNpp6NFvhGx00c=;
        b=fR4OULusreYG3S0SnfYJs6KuJuEMtAARWPEW/B0jfvIWGdBh+bvUbqvqFAYk4C1FXe
         QDY0vuirC/CG3VrwBOiFlKoKNd7xxVKU63JygUaabxt4omfa7Gp/cqeXcvkLsBfvCtRg
         UbrxqXfLVRhoIcX1VKhsGrJ8O2VX2bbdD9VwZAi/js5oMgv5X4bIKE7ieCiWwpza6SaT
         faTbqrjg25C/7pCMGZqN3kmZU3D4ian4J0fKIKseVQHLpzMQzbI7cAe9EbRW26Z8AlYW
         szJ5ZmjDVO3799rTgLy28kQ7lXGDKadZOvodjTmENCTizDwjNtW30XfmodNAnnhkUSgl
         1U7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269454; x=1796874254;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sb1azQpr1q6o1NSjpdjznnMGXRIRoQNpp6NFvhGx00c=;
        b=rt5Vyb8oa/tT4hrw0+J3xZPDcZ27tb+59W8GlwJ7kq6Bthbg0VrkKh7EWVA3mOwchC
         m9QtfglVanJQt77PuJ/Y5+OKRXW0KPN/LQ7J7nKhnbK6K04oMVVo545/9ITV9JPXUhDe
         fqN2CqXYMDd3W+wi9Hns1d+7YM2hvureCx8lK6jEwEUFM7I+/YUaQsjiBuNdqh1MpMSy
         ZYSERLUlQ7DsdIwbq4iGNwFu1XEt0IAqapUNnQKGr8zK5F8V75M2XnSXnzvPeE2x0Leg
         KnUYUqmi1DTCdgNgPEYWl6v+iG1RNT0anoXIQc0Mmae7z1bQwd+dcTawIvZo2lUzb8iF
         pj1w==
X-Forwarded-Encrypted: i=1; AL+hErG4SSfMS0F1JuK5pumZsBMPptQcOid0r5T3634kSW9dxf6UaFi5NZ65+38lZa7zFSVjPZamhec=@vger.kernel.org
X-Gm-Message-State: APuU4Z9keCD7awJ+kp8mPqsFieZ7J8ufPNiVMo5Q9tFeT+A1ZQmDeh6O
	LMSqbhlTq94Hcu8AhrL014cGN1XmhMupvyYrZbGninzCGHd18zSxRcuw
X-Gm-Gg: AZFdTZfT67BvJZkaNpunq9/lRGfwKFgEzzmqQ9ZzQraE5qfrPStdyzAtY76LgNtUwf1
	NHvGTQtzUvk0ZQjzZKwYAMB3Nkts8SXbLqr0LpWUEtpyAI792/ue4RhoReqzXhFlvczo+fmZhkx
	dG3D86W8eIIL1HdnSpoCnaM+tsOOTn11RPDxnecIT3nfyqPri1BFC59czs7rVx5xoyFDu4UT47H
	+A7xzVz5CTg8PqXHY/TwrQAIHIVYW7xSFB+qhQkXbmfBz5ImRU3o23IUGTqmxRD+eiqkghG0uYF
	kBLqdiQTDtdbm8z7EeRwWm0erhflgXEvVsqo+xpIRaou028HCklrZB16TgJZM7C5lZF9Ni+h4NU
	3vihhHfplcOmKJCpSPN4yezJgs4X9fTzFyT3l4Q9wRcVFMj6hDVTqk1ooQcN3th5UD3SW8tynWI
	YCnZKvIdkCxnBfosP0O+G8ASAJoRz8mQbE1xwMaSb5Sne1h/4ISA4Tq2m765Nqn172sjY1P4+kM
	zBnkCKz0SB7saoTG5Gg7urVY5047Fte1Tn2JDtCjg6ErAZ1rPATshgpEemYMZ7Mcb6YrOM9c8Sl
	HX3edk27hdhwxbSH5NPSb84D4rRKeUW/a8caGMtAhaqkpYt9rwwihUJbObR4u3IFfNGcKyn7qVU
	WauQg0M7K5eJN6SuIfEM8FjUw6MsEG4p8d5DoxH5hpx4Ne4Ba9DJr2N4=
X-Received: by 2002:a05:6a20:2f98:b0:3fa:43b:3b86 with SMTP id adf61e73a8af0-4014bc4a0c2mr44925142637.47.1796269453979;
        Wed, 02 Dec 2026 19:44:13 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f16b41sm22900920b3a.56.2026.12.02.19.44.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:44:13 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 03:44:12 +0000
Message-Id: <DNASDMQJJZTS.3JOB8WIUNZKRX@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Kui-Feng Lee" <kuifeng@meta.com>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Skip same map struct_ops link updates
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <bpf@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <20261202053703.938201-1-p@1g4.org>
References: <20261202053703.938201-1-p@1g4.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 09:38 PM Paul Moses <p@1g4.org> wrote:
> Skip the callback when the maps are identical.

> @@ -1409,7 +1409,7 @@ static int bpf_struct_ops_map_link_update(struct bpf_link *link, struct bpf_map
>  	mutex_lock(&update_mutex);
>  	old_map = st_link->map;
>  	err = bpf_struct_ops_link_update_check(new_map, old_map, expected_old_map);
> -	if (err)
> +	if (err || new_map == old_map)
>  		goto err_out;

This changes sched_ext too.
bpf_scx_update() always returns -EOPNOTSUPP. The patch skips it.
BPF_LINK_UPDATE with the map that the link already has:

  struct_ops              bpf/master      with the patch
  ----------------------  --------------  --------------
  tcp_congestion_ops      0, broken list  0
  sched_ext_ops           -EOPNOTSUPP     0
  Qdisc_ops, hid_bpf_ops  -EOPNOTSUPP     -EOPNOTSUPP

sysrq-S disables the scheduler, but the link keeps the map.
User space gets 0 for a scheduler that doesn't run.

The bug is in tcp_update_congestion_control(). Fix it there.

diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index e3f462f..5658f24 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -148,6 +148,9 @@ int tcp_update_congestion_control(struct tcp_congestion_ops *ca, struct tcp_cong
 	struct tcp_congestion_ops *existing;
 	int ret = 0;
 
+	if (ca == old_ca)
+		return 0;
+
 	ca->key = jhash(ca->name, sizeof(ca->name), strlen(ca->name));
 
 	spin_lock(&tcp_cong_list_lock);

pw-bot: cr
