Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254660;
	b=3uRLCmcdwjQMUSRwX410qO6iB8px2pkyuXvJI1GyFRfyetbawZfal7pwd7QL0CEDUsY2
	 E8jUtpVqadivYnHYNUCjjLm4dWs3as84KApwnmUoZpWBL2SCBtatSeL8z+afZKV46hc4a
	 02puCs1aB+pKyKTqE1JYonkk/dfrNrNKri9hYUc3XXNEaOHY2UGY0kKVYXzr5D34iuGui
	 0SpFMzg71bdt3KlBCycKFWr5YUVJeW8Uhyv+e6au3TiNbX1WYFIIxF/CYLveDnnmwKEt/
	 VyJr4mWX0FIZPCgV5jArEGP9JaFEE9oBjXtsifGC9Mf+e8XH+vCIh+LvOKNVgKKhKVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Pgas6FmCKLSTp835CyZk+EsHdeaJL6zU/sXU8Tr86Hc=;
	b=yE9/ONIb8VOWiEQZryAzgnrAyQsalTeyRbrMDOO7XwkgLmQCRAhFsbNk6+YjDMF85Zgg
	 /VmfQKli7sgposvCxo7JUwnUnZc1955rxXZPrArupZmY7WZT+IqShhEa4GE9XJYAnns6z
	 6HlaUHoQlQAwdo11oFvzZmiov1gYmKkuEPFkI38JHSbcCFEz9sq++H7uAHh0Ajs+jgysI
	 SlN6qEPr5EP5RgF+a+F3dOPft0VNP1n4/efSXACMylWyDI8nErYca94hfLrCDGhvgYej4
	 QenofksjYfeGU75CgGz2GVbSb6llfOZHJUXlcFr4i2Se9tx3o/e6UrAV3+4E2z09zuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=j+oVHida;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1F6606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=j+oVHida
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso8620565e9.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797254658; x=1797859458; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pgas6FmCKLSTp835CyZk+EsHdeaJL6zU/sXU8Tr86Hc=;
        b=j+oVHidaKDo5AK3qm9tX4p097NauYP6DlWwOP8mmAddqd7HcF2rng5yJF1eiYl2kcM
         SEidRDgnCb4fLgVY+y14xSejSQsZeiY7Bq4gEuEwMAfatvt/ZCcGBIFQZBF32gvuiUwo
         Dzl1im2KcPVktl01VQn7UZcOe2BGcz12ViDsrSa1He2uz+lgnEO+7DK47BBNFs8bodho
         s3wWJQJaUf1KK3+g5f/qAP8tDvArxVm/Vctj6UbbdZKNVf3/j9q1HL6q60NgGS885fX5
         g1V6TPR9I14fQQJSqKXGYMQ9uWWFiYXkmV5nFHDdt3DK8G2Y8PlICyX3xWEf0U7nfu7Q
         nYDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254658; x=1797859458;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Pgas6FmCKLSTp835CyZk+EsHdeaJL6zU/sXU8Tr86Hc=;
        b=i4xdN1IEkbaiZJr/T5j0lPDtng5CzHKZzaaBMRvC3BSYLsXBvVJwVleIhCQ8e3ODpP
         x/XeilxGrW1os/tpdgYfYRDVKhvTqLl1JvYYnYGQR+svSdHRQlNt+572NeuUoAZGpp47
         XBkkOO8L3h/vX1nzJvdZv2/X7kmC3D8TexwFfkCnUTWV9lqC6zf4321dlE+T4PoJLsWQ
         FUM4Aioxg5ZODOM//MDEPjr6MLtYscUE1UYrKpYKUZO0IWBQdANJuIM6RX3BJHrr1MSl
         p10osvHCX/yplCsoG8WUGyvgGa6BnyVsw0YhkdNuDNJk+SJ/i0Rp13RTJO3s1YWvUxTa
         WNRw==
X-Gm-Message-State: APuU4Z8xy9PHEJdp1GIDl0pLddKgyYf+rqqXxnE2dKhzaWRQ/WO9gTF+
	OQJ6xdciTDbUSDqCx3AL/v8TPiSHutmC13k24PJWD9lkYZ86dg4w308Ek4sl5iB7t3BgNewxlEI
	Bqc3HVGM=
X-Gm-Gg: AZFdTZd3ATc3tdvsiizcWS4RV6iJTrHXm0u9SAbmwda3mabQj5GAV+OJXkw9BRgwmaQ
	WjSHUGXZKXro/Om9nXfH9WkaRUMLOUyohwFmgbogMmx5uLEuU23fAlmGpMB7BLgfOZjLVvG8Q+R
	C04k4HdbdQi0GVVrKDyBrwGn5k69+zF8P3h3i5y5Bes8v6GLm8HgeBE441qyX5QALd7G1lzB9lT
	FLLrWY4JaXzh09yi/y3A9GpwB9WSjYy1LCQg49bzr7cI+ZPLJnvlXJ8J236sl+xNJ4DYmKxCJu7
	/H5PKyEF0/NUYz5re5T/ziUzP9xxp+CQLCE0ShmexW7rA+zAw5bJw3gu8cbxsuCQ/EDobi6Y7uT
	9AOH3htpOoidSKxXLCpBLdnXBbgUhWL3FjaIQu/z8p6gIDAgnFaxuKU7IntLbiC+pSqqhFwXv2P
	3PjpkyE8R50KI8ItFjsCo2a8npvkPDtx5rvG6UEOVtSqrPTo2KG1HhrLQFOxV67pHvatqiyXwDa
	hccOmlwtBB+SlGBrp8a3zz4a0GHjUkqois1U4K2SMAJVoVBCkQ+/S/OaJPhtwi8MtHzbT/HKj4R
	sD4MgvZSJqvpRB2HOG6zbwgt
X-Received: by 2002:a05:600c:524c:b0:4bc:2f11:a0a1 with SMTP id 5b1f17b1804b1-4bc34d44d31mr130513455e9.10.1797254658275;
        Mon, 14 Dec 2026 05:24:18 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm257376895e9.6.2026.12.14.05.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:24:17 -0800 (PST)
Date: Mon, 14 Dec 2026 14:24:15 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>
Cc: stable@vger.kernel.org, linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: recompute the inode checksum after restoring
 inline data
Message-ID: <20261214132321-ax_tyQedONHcLv10-petr.vanek@e2b.dev>
References: <20261125143841.928615-1-petr.vanek@e2b.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125143841.928615-1-petr.vanek@e2b.dev>

On Wed, Nov 25, 2026 at 03:38:39PM +0100, Petr Vaněk wrote:
> ext4_restore_inline_data() recreates the system.data xattr with
> ext4_create_inline_data(), which marks the inode dirty and so sets its
> checksum, and only then copies the saved bytes into the raw inode with
> ext4_write_inline_data().  Unless something dirties the inode again
> before it is written out, the inode reaches the disk with a checksum
> that does not match its contents.

This patch is now 1/8 of the v2 series, unchanged, since the other
patches there depend on it:
https://lore.kernel.org/linux-ext4/20261214130526.1892040-1-petr.vanek@e2b.dev/

Please take it from there.

Petr
