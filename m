Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662357;
	b=kf/ya27NEe2kxSbP3Ei7cMME3ogS4oBBHZcMLyhblw7caiUHdhaUHe2xA5E2bF9wpbQ5
	 PaKMQmTMvGFBdTezvfT+mz4zZnB5qoCqAWKdBG+sNuGwwlSNvas8+BR3jI/VxGu+bsS0w
	 ynZJOluvfN+KVVRY10kHV25pWkE+84E7I2kuaNHb7/CH9eYHsTvyXvJmcslNThfPFnnZr
	 ZjC7NWHy8iqIfB9vfDjetRCBNgbyMhEHLC4M5IxJXQz2aoDJYcXVPPbgweijvXo52SNRq
	 99M+NYUAm9zEXIQOTcRiu2NCVFZNt40ehKzdkTlBsvtl88jtaIA2tM4jWHJoRpzp9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
	b=OtxFDeoI6QoanrfrOsG83YZhbi4cSw8ca0Ac7cOyhVIIA3ijyUzErtYOlLrWNps/a8O0
	 v3/2mqfUdNjy2qL+wPR++DcHIZ9fe9yvCG4B45RiWAFhzWDFQN4p9cE0B7kTyMVEG7h4Z
	 tyO//GdRmknxEGYC/sKfJHHG9UkHtbht80CweX0YUqMyV3Kwi5RnZqd/adgPeh/AnY/ts
	 cGDO4IMs4Hn8gHurvVTWTybPVgF8PeR+ri/8I5lCH1dsWvwsjRPlcbJP5VYNb4Zlww+5o
	 6GHn+scBETIjuoLH7vn3CR7/8wS0nBnxelfs3yy+AKcwhkXHk5aLRWFN+8ZjViwUXjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="m3IiV/Fh";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CAD606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 06:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m3IiV/Fh
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so20461705e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797662355; x=1798267155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=m3IiV/Fh8CCb1B45yw6P7m/B7Osn3GKB3ESf2oNBsUNrJydzu9bYmnHchMrokz1EBv
         PMsupI43LFML9uhtDnspUz3RJS2AMZRAcC1r8Ynr9nINeyO0SXqfReEJSe4c2oxaTG7q
         VhhKBRKc7R23FG/CQF++OrG2SjvSnv58PJ9TjfrzKhiDb6HxpOX3NWPygjq9jOdfm7zO
         9HP9btTD/Ndxje85wwvYjRFFP46t9gV2y7UGfU7cu82/15kYuoLwReCVAYiJRgusLP9x
         q7g3OuOlE9JFFgZPXlYtqHkFcmevNF128oCAl2Bn1c6DEesS9axmmkUNsL8gP7IVFGh1
         QDWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662355; x=1798267155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=cSEwjFMWgVl/X/3vaGeDaGkdQEhMVTLsBAnDvFoD460fXAFTU1b+5j7B5WKwL8APXd
         7GKf+MS7TAtLk+PnBCU2SlZQ7T5ANj6xeUDeRuduSQzUJEU+Pyzcs2lrH+x6c1sPuunU
         NBa15wsi9eDUXmh6GRzgSrBhcW/nEpV44q+N9FFx0IjxUhzr5VAgiRAdg6hJegCfU24w
         IN3uLIQXG9OnGv0c6do0Rccu3lqWcQeb09S4NIjwH5SpEBP9sALNuLO47JTELLFUCgQ2
         Y4rcbxn7tDAeVTllSguOmQ8sS/+Xu3+M3WkTIueq1t7srtzb46VZWaPISbvXF8oRO6z4
         l1iw==
X-Forwarded-Encrypted: i=1; AL+hErHltuFVkDyWcnAyziG5qZVotrpYL9oNsdCBc6vHx09K6QE4QbLATJoSL5pWYSWhuduj35CSIjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvQ9pqTHtPtVzpvslDg2/OOTfQZpm9PuL4ybU+R9YBnyP7Rqch
	2cx4cRvBv5c7r7i2dYtUkRUuCgAmZUxCwXUkhamY0lrl4GSWarIYpu6j1xOYSZ0bQNk=
X-Gm-Gg: AZFdTZdNNbPWs4Y3tGF+rJ5O6faLxI20DzZ9tqfIT0u+1uqtjC+P8jbA0CQkZqXF9H+
	fkJypzvlNSzMDZeL9XeKWuR5wtgDmtmMBcgFAC1O0+jRBzudiCvk8VbV40CpnBHpBd3Q7/6KJkM
	tcKf57DfoLV1hFRlnKszgCWO1Gd8EX/amY/IgbqkU6SGAs8e/CIzxAszlZy/N6qNXuDoU5ZqO0K
	uxY5nbOItQZIUdikzw7edDgeugJqhEtUv554FzxuC/zSoVd+fWXMzWLJzGMHu6Un84EET7lwX3l
	hGVJul6h2nmn+dK6142pUBlr6YK3hGR/QmWpIviyXGupEsVccPutlRpMysWw4ht4SU8eeYiro2a
	lYDyxW3uYOIGxJ3pzFqWc5w4HG6banyPuuW2+u0WmJqdpmR9KkDBQDZqF6m4E6C76HoApsRoShl
	WKYKDGDmvbexX9m6oOSAYLuuLpO2VAlIZar5BTYni/WvYT5HrxWWKjO9SKJY60KPWh5wUSRVpQM
	AJ0ZyuaQWa1ftG5jusMRUrw7KQMaND2VH3fCCvfYNSivgEMa1kHVEg0wPiLfdg4OFmCMZZo3tzP
	fgRv6TMrNwuvxBioYFiOwC3eZv0ta0Lm+lv0xWIsLFz4vbjyTvE/Bscu7QXAdxS3B3WbBO7tT21
	mfg93uN3UvxILMFCUrbwXckX1RlWjT3sW1IfC5C+Q7MVMV09wwZbH/CeepZylHHIEwT9gNSBsIv
	Joqp27VukHK+UwNWX4TaVAjFAhV0zWGQ==
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bdb28d1e20mr7846245e9.32.1797662355023;
        Fri, 18 Dec 2026 22:39:15 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51aadasm5217975ad.57.2026.12.18.22.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 22:39:14 -0800 (PST)
Message-ID: <5b0403a9-66a5-4b9c-8d87-3b2b2b69d12e@clyso.com>
Date: Sat, 19 Dec 2026 07:39:08 +0100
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
Subject: Re: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption
 context in ceph_atomic_open()
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Chao

On Fri, Dec 18, 2026 at 12:05:34PM +0000, Chao Yu wrote:

 > In ceph_atomic_open(), when fscrypt_has_permitted_context() fails, err is
 > still 0, so jumping to out_req returns 0 without calling finish_open() or
 > finish_no_open().  This triggers the VFS warning
 > "->atomic_open() left file->f_path.dentry unset!" and returns -EIO 
instead
 > of -EPERM.

Reproduced on ceph-client testing (52117d176e39, 7.4.0-rc2, KASAN) with
a vstart cluster.  The child of an encrypted directory got a different
ceph.fscrypt.auth through libcephfs (another master key identifier, an
empty one, a 1-byte one, or an unknown cfa_version), then an uncached
open() from the kernel client.  The same happens with -ENOMEM injected
(failslab) into fscrypt_get_encryption_info() of the child.

Without the patch, every one of these gives:

   ceph: [...]: Inconsistent encryption context (parent ... child ...)
   ceph: ->atomic_open() left file->f_path.dentry unset!
   WARNING: fs/namei.c:4399 at atomic_open+0x32c/0x510

and open() fails with EIO.  The fscrypt.auth cases fail like this for
both a regular file and a directory.

With the patch, open() fails with EPERM and there is no WARNING. There
was no KASAN report in any run.
.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo

