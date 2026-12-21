Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875144;
	b=x6ASHDhM6v4VU3N/9VjC28ZEu+xLuZFO3BGHQwwvxqjJzkbo/Ai3BkKRpyGTUdrSln3D
	 NnAWZcJZ8uYkmJ+aYxioD4VP0b08usRA+EyOWxJzdL1nwZfrLey/EFJs00TtTJKKSdLmD
	 29ES3+N/CN+LAM5Rk26FaRiNXqC78dP8ar3pjY7ITcSBfpTbC0BMAKLlw209C2GcRFM0c
	 iD3KtAibswMNEkB3As7bwpif9i9D1YPRxxMZKkLNXtyzrzWGd9dJsHzNnCY2eKBGQhqsu
	 VQQ1ogbiqllmV2upauhdYh6HJZEL/HmDe4Ry1ANtJBHZWmPk3f1i/askGe0gvsPBYKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875144;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=9iXUXYtJTP6s5BHr198/NOf3eB+tXR8hjNBQNnVSaqc=;
	b=BVGoZuLNadpfPjTBk43v65Z8YuAJxCpPEjzkssajFZ/2pk2C4ICxMKnSa2AtJC7hs3Nj
	 vlTc0iRRKNCXaGJgfp1dEOt9eRC+EGeBh5f7yE3xIjJ7ymQwvz82199mXHThgWAOk5x4F
	 Ax9gTTQjeb2vyHV9Pu1t1qi6h/m38PKNNaf31rq1OGxZSHzfx54TxkcXKtcuprZCo59l5
	 rmdSAOobK0fEYrVMmycFxaCwA8JBbhBgnYN3h5c7cKQZ4ei8FWHuO/ZaV/VHQL01dS9IX
	 a5wcLi3muv+GG0J22WS1qBowyhtveDFtxNHiHuj1+ATPlZ56qxdxPy+S8pK+BRLRo8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=pvswNjHt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05F6608A247;
	Mon, 21 Dec 2026 17:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05F6608A247
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=pvswNjHt
ARC-Seal: i=1; a=rsa-sha256; t=1797875130; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SA4Gy4p7yVv0ZMx4RHDQsjXS5T3T5ffkYqt+G/Zb4RYly7vaiDrmSQOJNRwbGKfHQzRGgEjw9NgjR5f74m7SjYKe2RBN3Wdp0fexajbWBIpQHVzc/FNCsiTP+M9qdcmbo+mRd/CGdOpWL2N/bfFYpS06g348MagdycH/8koEYBc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797875130; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9iXUXYtJTP6s5BHr198/NOf3eB+tXR8hjNBQNnVSaqc=; 
	b=DR4eERdfrEP0UC/WvvgSG+hY3VgoWbHJDimcNujHiYbBIbtetGNfYpw30O0kxYC5AjY6E154x8xyxoBJIiJ/llFftsac9KIP8CByaMDcCRklxWoJcdoceUJgllPkWymZZFcB9omfnx6FuM82g/tGhgQc2OiVeY/bWrXZwM86NW4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=pvswNjHtC6af77BDFFpYUPyqePAt5EbcXJR+Az/NxAaH7v8H74vL/yeqRxuoNS9LE8eYNI+VyIkgKzzG3SIAKJ6NaXopiNjW7hnEWJggBPaqoDh8Ix3f1zX+jXPyVxHBrO+fNZuMyewVd0Q5D2cT2MV/LTrcazP6A3FSe6gnDnCEZtKjAodZUKxWnuOQ/tGK7twxEYLEHEhajHWHgVaoyXGYMwngmCVgDIPqgNHAsvv5Kqd/gDGwN/4q5Tv+nVpQApv0dezTk2QteHRoEWfotscgYo22Tscno0dgTUuuKTyp+00wXfVhkVzC7h+OGXwjRGImqZ/oJYH4vZtoLz2t+w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=9iXUXYtJTP6s5BHr198/NOf3eB+tXR8hjNBQNnVSaqc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797875129129185.14227054517505;
	Mon, 21 Dec 2026 09:45:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] platform/x86: think-lmi: free signature buffers in
 kobj release
From: Rong Zhang <i@rong.moe>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261221161022.557060-1-0xbeac@gmail.com>
References: <20261221161022.557060-1-0xbeac@gmail.com>
Date: Tue, 22 Dec 2026 01:45:22 +0800
Message-Id: <179787512202.289745.7481265075667645001.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Yuansheng,

Thanks for working on this.

On Tue, 22 Dec 2026 00:10:22 +0800, Yuansheng Yang wrote:
> tlmi_release_attr() frees signature and save_signature for pwd_admin
> and pwd_system before dropping the kobject references held in
> authentication_kset. A concurrent sysfs write to signature or
> save_signature that already holds a kernfs reference races with
> tlmi_release_attr() and frees the buffer a second time:
> 
>   BUG: KASAN: double-free in signature_store
>   kfree
>   signature_store
>   kobj_attr_store
>   sysfs_kf_write

Usually it's preferred not to trim the stacktrace.

> 
> Free setting->signature and setting->save_signature inside
> tlmi_pwd_setting_release() instead, matching
> commit 23dcd7497c22 ("platform/x86: think-lmi: Move kfree(setting->possible_values) to tlmi_attr_setting_release()").

Please wrap the commit message at 72 characters.

> 
> Fixes: 36560efeab32 ("platform/x86: think-lmi: certificate support clean ups")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

With them fixed:

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

