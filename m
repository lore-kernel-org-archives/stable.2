Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608661;
	b=HhJjGk/uNWAaUn3kqePdr7MsuXdHkkr58JGNvq8uRZz+rjaGySGPBAdvVwduG1mG2n4C
	 9O2PxayjOVVVXTuUh3VDbp5EJNf/cq9l8eVfh5RDZphz6nRo3N6W/nzyVD8OiZxZK88yX
	 LvL4P2WXEFvBtCaRKN9WbaZqrwuyuk6kbWWaXHPSmVq79AFF99yDAe9+qS1ExtgCMbqjH
	 SGOBwqQvlbHqyroD33yzCJLR/quI7c8VSALaeWxtoaKqwFSSJRp73bC9x7aPARea0h6ev
	 bOF+H+ny1626/iZ+qQdk2rEuFFMGu71MxzuXiVBPy59CDz7VjlwBFLKLQYqRe9KSRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
	b=y/9kko2mOb6j1pNV75lQt4HefMPAA24Wuq4lTdxRFrJ8aJPnGWybRJkLmGL9GXadMC4j
	 i9bCBxDDBwdJZro7e56PDriVd6GzD4ob2cpRJVweaOOFS8HfnGQo/SiC//eOgpfrlINih
	 r8tZV7iw2LCk+kb4ms/FQ3ZIM34ZF9endsLRiIrcnnGYz1amzkXwq1E9O88ftzs5V5EB3
	 iNMR4r6cLGGlrp2/dH2o7Gr0JZav40me0wts0+scSckbJF91ds21iQ7oY5o9JSmOiRnBj
	 z1uzkPa7W8GuK8iZNGb9dZOJnBCJ1kOUVRs8RpG31rh4gtzP1IoPZ+gN6SPOzyLLR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Lco3ZmeE;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EEF606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68EEF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Lco3ZmeE
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-50efcbd93deso797518fac.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608660; x=1798213460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
        b=Lco3ZmeEXMieTpYwTXppvk1OvdfTdgfBCzUjQ4QlkHUc4wQ231rvzjo1w0GYfDFox2
         F9fKi1VrwlhNLv5CZk7uKVmWuBtQfjez13tFJ9O5UyzF7Q85/O0MNxrEyGa/kjsdhoiv
         lqBi3c7Cyydiec0YgLLaGTsmHjs964cKkV6ODyRItE/ih9BggHrWnLgpoP8xv5+rl1ia
         6KMgFVISIsI9XeDayzizX9bOzhG4X3xUX5DzlnCuHhUr9O59xAgnaulvMXitljiszil9
         dFLq6PiOIvK4QhHjrfqDpnWBqi1aWKE/Po6jLZa4aw9K6GxqaIvr3H/+fU+bEf2Vnunb
         r3hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608660; x=1798213460;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
        b=nmz/0NI13yZYmYj46L9AuDgHJbbY6gcCpD5ltUGBkUYtwjSuloZsKqLlz8/dcIRv10
         PvytoX353Ziors+u7NqmE6Jp/6amM/wktQEe80EsaXL1fG9r2l9qtmktKDj9MeslNIVb
         luA836GFUscw9GgSMtNfSjKF2kvMJSddhmz06brgtqEx7Eb6r/+GWPoj/opDuQN1Y9aE
         P8XTSaG/Bh5Nk7TJwcNmv0TVhAek4GgP+vUpmJL/XRR06QHCNrKf5/ILNV8CAvKtuu4X
         TuwB03JFF/O/q3Kt4ndzvUS4uDg7Kql/ObdfdyxZqW8RPT/+32aviGkwimRwQGkEiFSO
         /8wA==
X-Forwarded-Encrypted: i=1; AL+hErERne1Svqgdx8YLuSwzjraomnNuG8XKzTeIfiU9XJt680s9Ara8x7nQCfXcWys2OPV4NlTciNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQUQOedboTQidLuhuwyqCNI9ss5FbpyHNCuGjnvkvbQTM6uOqz
	FOLlsti6GBMPoqHMvGbvmL6ZHP+hXTVyRJDNFpOlfXjIXKLVXNtnTuWvJXud+3+sqXY=
X-Gm-Gg: AZFdTZflRYLXIsoXekZsQKESIRd6lDDJQg+7htd7Iyel5EvK+8Nm/FvzY/rwYuutcSq
	cxlxz7B7MZP2a8oakre2XhsIwGyLCjj1StYH9XNvnia7h49C0FcsGT2T5/UiYXONL/7RweJUg91
	pc2TsrYZDuqkBgBRhZiHjCvllgwo0wa6avtLOZI/SAdAZN7AtK5Z5QHNA3aPLxjJKTN8SZng1jG
	s/tEttASNiAKotzgMpAtZqfW7AY4yC1mc+iT8mUrpKmdvn12Y+QifZSbondG94OZkpGclBG93wS
	TklIERiA9agFzh0YoNDqNUV4qS3cLKMF/HkTlF3/4dwQ/rf8/wNsE4jGW/p3i/yZ79CmdO/Zpoo
	mAqzdlaDWgHQinRvRmBwHjUGQg6Zz46VYWUt3f5ouQCzd9EcTMT0YFZ1dAaC1TE780OjTRE9Jyz
	RMCym85KafufGZ4vWgNeElESC1gRqntC3UbpxQq8X4sonurz7eiOzY8H3zFxaobNUG7DtmEIax8
	gL5b4TSxcbxuC+TbAtwQPCrlqaT2yt+qqKS1M4ZcvVE26D73Fn4iNvrfJWJF4dR7nTbXHuK0gS5
	iqzbIeKO99J5/N/5eWsO4V9J7JZUufigfnlfvrJs6DkazoZzfQOuuuYYZ/i7XCQpGsAAnk3Z2e0
	Srj7nWNfiQA/QA+h/c7IbNkuI/Ep0jtWnXW1UFBjbRdAC3rJViqqPd5wflRrSGTR02GTN
X-Received: by 2002:a05:6870:3190:b0:47c:f23c:31ff with SMTP id 586e51a60fabf-50c8d17d423mr4603217fac.11.1797608660420;
        Fri, 18 Dec 2026 07:44:20 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50af7968018sm6467399fac.17.2026.12.18.07.44.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:44:19 -0800 (PST)
Message-ID: <4d8534e6-46af-44b1-8a15-39a75a9a4db9@kernel.dk>
Date: Fri, 18 Dec 2026 08:44:18 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Tian Xun Ng <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218080359.19123-1-frederic.nass@clyso.com>
 <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
 <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 8:02 AM, Fr?d?ric Nass wrote:
> Hi Jens,
> 
> What follows is an LLM response to your message.
> 
> On Fri, Dec 18, 2026 at 07:00:18AM -0700, Jens Axboe wrote:
>> What follows below is an LLM review of the patch.
> [...]
>> The last sentence doesn't hold for block devices on current kernels.
>> Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
>> generic_file_llseek_size() only takes f_lock when
>> file_seek_cur_needs_f_lock() says so:
> 
> This was true from v6.15 to v7.4-rc2, but it no longer is. The
> condition quoted in the review was the wrong way round in
> da06e3c51794, and that was fixed by
>
>   1448959fe3d0 ("fs: fix the SEEK_CUR f_lock condition")

Agree, problem is the for-7.5/block base is -rc2, hence it doesn't have
that commit. Not an issue once merged.

-- 
Jens Axboe
