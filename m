Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786535;
	b=eYCHGgueEqttGJdyBkrn2+Vq0U7VYeW9NRXyIvGQXcGAuCh2khNSxJ7e/DJGS63nAHuU
	 ktrPHW950QYASxCMtDUg/uepxRSgvr+KKmMTNFQ4ccQR1GTntU9IgrfHu6AuTcV9PcrnM
	 jtLi3GCSeHUKD6rAu6vZFIh8mgS3TyRJuxAzwDdUXR/nD9ilogCWMkvHxOhCYWc/+RHSd
	 rL8eiQe3OVMqgnssT9GwzRGENvUEmEdJGbvd3vZH0aW9/F1VRSNR0Lz4si1kYkEyW1os2
	 ncMJNblW3nC0uGqsZELPmj0zfislrnLwLYK+Rv0lFSMovmm6eudElaT3R8XOfFme6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Eu4xT4SStuzI8TD48qDGH1QySy8SvnSUQZgUXQ4h4iI=;
	b=bHHhE/9watV2CKSGN4iR2e31euE5VJPqhSAEGlcNOqcM79KOC1Q6HQJReLoqsptA7qb1
	 nsKkGnoTCio440Gx2MgfyThwdJRJ72REgHtoeXXRfgP2oXhQcBIwhZ6x3wvlZXO3AYtf0
	 4i0sJepkd6SlNckQtwqoL2VUTin7msqjFYkKmr3TKBwe+hWe2UXP35k+idxn6NutlK8b8
	 tGbAoaaLTv/ZEScErwii8TOui1oKY7BlPl1beHGc2OEQ5AywaQF28ruCzptqW1lVeTvhC
	 mVzCGiDdN5bOqgocjQXXso4bJeMsXV+/CGFA+OsZ3Ev3T12mA5hNxwWqhOrMFAiNzVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xwvu9WoZ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1303606A691
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1303606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xwvu9WoZ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385d8a00598so493520eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 19:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786534; x=1797391334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eu4xT4SStuzI8TD48qDGH1QySy8SvnSUQZgUXQ4h4iI=;
        b=Xwvu9WoZMHAoEoqULR32E9n5mKk7E2ahgyJRhFkjA10yGuF2L9qdDY1VjyjjC7pgpc
         WvE0zW8eVYqTsbCpI9AZcp/E6r4FAEkUr0UmPU7qbq6V1KuvBSNR2k48wTPgd8w9ldjA
         BXP6JKu18e8NjwMBJ5prdSeH1Jvky02fY5O2hSc0qgr8DSorwLZl8dwoJtMv9L0aH1X7
         AVbeJFNfRkT380Y0PNK+DdSip0oVJrVrJphr+CIHBR9hGgYQyoJM1RELGhgyvO25RND2
         b4H7bpcxeZYb+RLegr9IdZ0fj4J9a8/wNT81u6J+m+Hd/WMfy6RnCLY6/5IS50xNFHFn
         T8hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786534; x=1797391334;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eu4xT4SStuzI8TD48qDGH1QySy8SvnSUQZgUXQ4h4iI=;
        b=QkXtZYF8VqukOfsituw7g/Rbyeti2cpDVJCONg96Xa2hPXAQOHSjXrWxKvYaflRIP3
         7OU7mtM+EUWE830UkrZLl8j1zhgZX5CQVwEZ8EV7M0I3FfxOBA0YswfWtkfimOC/UnU7
         guhoHvLl8l50n5NI25MgHY94LTsj9vOK5Ci3ORaNGoq8s2tQrXrMHWJqrVrjlCjcJUrj
         irwPjw9kBf9mw8szMZDITR5wI5pdslh4xe+x5rlowNlHqF4ZxiiTNxd3lSWptNVBM2Ix
         Ef6CvsS7J3G8SbTQ8KnIVmwc0Jc5UrlVCUjXeSqF1qjtzwzMF23y0p67OmM51fq2nTIO
         t7fw==
X-Forwarded-Encrypted: i=1; AL+hErHaYxXqqRSj43Y77Cs7tf7dr5ujlkxViyAjavQQ5dQe/aOP1Y/2uo0U+BWqJAjKP1KPsPwtNg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcetAilUmoG5zt+rUuY28rJtyVLzd0LDLlM9LmO0PFx+J+11e+
	I4vV2Yh7M8SydtWZaKh3OC4mTL8lUfUzoyfTRqR+7/yPzw7ee6Svkrd76jV2zzjEWcE=
X-Gm-Gg: AZFdTZc62v3BPsAsWPFoPBrfHbvDKj8DU7mYMV18pW2rwa8k2BlTnFwVpHLiN00F6UG
	yN1szJLAjCxRrqxPxreAOxW1pWHuZ8Z+TbzvjkPmeFGSYCBpzRLs3v6rneIhqcacsUiHsCDF8aC
	GwkbcDUfSyWpHjDcV0n2Bw41zPrIv/vfTlPglChyoga2hisAEhNYCpj966eIV0l2jdNjs8QWXJW
	rdj9MkbV2Jgvo+W2Kq3l9XEULlYPG5scVS1ay2omG6irS5wLed9OKd+fydcSNO88TOY7AgOhBVA
	OKd/Em2T/IjGQZm05QXw8lBWus2VYItFAMj+L8sgWm3sXfTJqQdphp3AFT9B0KPxmpT64+cpKWc
	SKvN7gZfecKj7P/TgEuaEbPoSFFw38PQfO54o2QPtkWvg6ZU+DQZhRxnLCvcJ9g283P8k9xfnWO
	BxszDD/QY1/WiGgnXjZGZui20RK3sJouZqABzWaL945cPH0ylEDvwONNE2WpTTRDWLcqcWezA8w
	CW8s4r2AwZ6B5n1bL/qrJ+LNgcJSYeFSRh8mbnaNDLoH8C2iM/DyfUwqJ1pkXaZYZLKesg/61hf
	QbUTXQcimEJQlbINV7mhD/sm9ysuDu8w5sNWCyMTO3aSzUhEVXmXkJkExz5bcIKgwXXlWGdA5zo
	vXF0DLHb09/j1qFh/bRjJjgLdaJqEpwNKuIpiGyhgHCa0AL5j
X-Received: by 2002:a05:693c:8202:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-389bc393a52mr1467591eec.29.1796786533693;
        Tue, 08 Dec 2026 19:22:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-block@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261202080930.1338801-1-changfengnan@bytedance.com>
References: <20261202080930.1338801-1-changfengnan@bytedance.com>
Subject: Re: [PATCH v2] blk-crypto: clear REQ_POLLED on software-encrypted
 write bios
Message-Id: <179678653257.15559.9999007463362188088.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:12 -0700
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
X-Mailer: b4 0.15.2


On Wed, 02 Dec 2026 08:09:30 +0000, Fengnan Chang wrote:
> blk-crypto-fallback encrypts a write into new bios and completes the
> source bio from their endio callback. The submitter only polls the
> source bio, which is never queued to hardware and never gets a cookie.
> If the encrypted bios inherit REQ_POLLED and land on a poll queue,
> nothing polls them, and the write stalls until the request times out.
> 
> Let the encrypted bios use interrupt completion. Reads are not
> affected: the source bio itself is submitted and decrypted after it
> completes.
> 
> [...]

Applied, thanks!

[1/1] blk-crypto: clear REQ_POLLED on software-encrypted write bios
      commit: c392ee1c468c45a80af84a8a5c5f8e832b3fe9e1

Best regards,
-- 
Jens Axboe



