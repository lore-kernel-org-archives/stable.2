Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515064;
	b=N2dM7FrqNg0tjjoz6xmVsqwazxyIyx7If6KrmgSM5FHzojgbxD3fbmhSC/PxemSprags
	 z0CDQmxlOkGXEmUp/fkS2Zmq4eUjBgK8RiEvzVHXlThDIoWaUhOBO168ocZ2SCCwc31/c
	 +dHna+aE6MyrL3/kMWQatnMMKahdvxSl0dFzZoQXXcq7Jq16Xm0GCH49OuDMhtTva0L21
	 VZcXYpOO0fQA4kTsmdbFqJsSEfaXMRpYo/0iYvFr+FPzqdZguXaYDUcAg5tp5VZRw91VD
	 60PJrNFGjK5OKYWw9QDOMEJ3qPJJJQMMZ7sAOkXNkzkSYTVoAW8LIQ/G7iAa5nydqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IvBykxTayGbBHAy8+PWaxfV3UhF00dZSqKfwS1aKWws=;
	b=VLU8GLz3Ch2ZgQK9JzU6KWQFPfI+auUY4cEKalQ1m6cM+cIEup3gMb2GoxxBz4iAX/xn
	 NKomISn6leSvQ7ReUWGKf/f0dxFxqvUZgDaMp6LX3KJYi+GKzKXipK/mTHyKoLMQSpFi6
	 yNENZS7JgacQCiil7cHx9hb0zFzypCcI2YmiY3IlF/kFah7FuyfAtMXxWtlY1WRoUl6Lv
	 nzBTDDDc1e/7pc8FlrbwDD8SgTXYvGqLnKcQuiJbArfIkDcExInQPtIqvuCIOu6L8zQCn
	 /mulduie/0ev2VjfUBDoQbInB17+376RdBbDzpUioDqiPv3jTS26IPIW9wjmYUA9j9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLovDWZa;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30B9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLovDWZa
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so319214b3a.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515063; x=1798119863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvBykxTayGbBHAy8+PWaxfV3UhF00dZSqKfwS1aKWws=;
        b=cLovDWZaAeoQIXAOTSleoKOik3orc0ip8h3cIBvFTCRoH7jnRJzrmPj4cvZj/mk97O
         gjVMZmfVfbCNWDcDm4hieuUTzdTdvoLpNngvUgkfgXQVTVqir1UuTBmEs/eHZXcf7/hd
         Ebzc1P/FnUKxyP2wuQ+bF8VTnjvngYavrgRZSpHO/onWG8Qm0zur95swNusPRht8esbQ
         UnJVHn7R46O2EVXtgfsOubUQRT8c2x6A3jr9OCtJx6GNe0PGLfnVyGQBXolFDsHEophR
         OenXHDDX1RvpCfwzfZQ26aXKoNa4XC7QEwbvkDdvHBf14AvazhSNGaGxvepw84CtShkj
         mBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515063; x=1798119863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvBykxTayGbBHAy8+PWaxfV3UhF00dZSqKfwS1aKWws=;
        b=PS7FkJfz1LXydWJ1zLYe+l6yl4C2l0OMTEEk55nmsFQvSlSsyaOUU5nEEAlvnddcFq
         IG/l1j06dFBzOp92c4jWQmfAmVqrbgTlN7itD9zA/tsg7rQgk2JlIuajh0I+LcwS+Yoe
         RTZZoC7oqFrl8WkW1/p9yr8RR7tdi9v/Pbdhm5xN1dYRagIx+NV5Np8gSSMIWbbA3AiZ
         MC3z3LuOAYwVFSu8Uz9ANoU0vyEQBycS05pA8v4uRIUjruMLkiTXlSB0sxVA9uaSYtr5
         w9lnl8N9GcuJYDWag8Ek/cU99bs8ep4olPElARHn+Y1Ibt1r7dqC/YI38T57VRspwGua
         /eBw==
X-Forwarded-Encrypted: i=1; AL+hErFjmxRlKfqsCOzVllzr8ueF3JKCa73PsvBySbeyeaXva6N00IUHFx4I4m2PRuZ74x7GJ2UvcoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6lLlwXwUIRnqkxU/Qsd9FzkqKsBEk33GDYOg1uEX5y1T4/bjT
	o+GY5i2xpNGNSBs5LbgYaDeQwQs8XWOmw9WkBPEKKLXTP3/6AFbX14bbBXz3egck
X-Gm-Gg: AZFdTZdwOHTYcU998KjI5Bkxtj6X3voMy6d6ia1tByYtgncLCZejrN22Rmhmp0CMxPE
	dMsa1aMe0OK2s6fOLXFpAbnlcXOuMu+CZrbQXhm+LrSYlgmKNcqCoEG3r6hnzodwUbea7MtWst8
	TSVE8Z65FiWvuZyjx1o6MVYeIsPkLb0fRDk0sMdLeNGHr3sp8oLWxgd4E0oAZQOwkBafONBVMs6
	MIAtPPK4gNiKVSGTXuqmcbQwh+3LO7oc9zeKAFd22U/q6ta+4Czp0+meeJjcwT707j3ZG5nenwN
	VnQ+yeOoCX7TEw/6FmLLU2i/iMmKk692UwNu510Z84dNxaDsxlwPGgFiu5NSS0Apu1mn34lRY9a
	NCT9YSsz4qnDZQP55mZyftM08CJv4fSx7BnK4FqQfYxMdy5Sso4sP/J7UtMjW8Na5GAdTR7oqnt
	LlSMT3BCrME1DWwm60h6eBz2nyXKThHQvWkzNBZ2YZZUqRasKCEaHLHZBl/GyJKxsdHYe5H5Hv4
	2OFNTW2iRQHVZeDIqP9IiA3sKBYvRpNoGgKu6cJzu9itZY3snd76YJryT3LjVrFURB1EkkXMoyw
	I8o54hQJrutgKcxMqZ5qvx8/1Z2NV5v+i4cObyRArLS17OSizsG4xKo399sFww==
X-Received: by 2002:a17:90a:e7cd:b0:3ac:a11a:7c7f with SMTP id 98e67ed59e1d1-3b96fe6d5d6mr1307694a91.23.1797515062928;
        Thu, 17 Dec 2026 05:44:22 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b956d1e8afsm8749619a91.12.2026.12.17.05.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:44:22 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v2 2/2] usb: misc: usbio: check the control reply length against the received data
Date: Thu, 17 Dec 2026 13:44:02 +0000
Message-ID: <20261217134402.120850-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121458-preorder-mockup-3e45@gregkh>
References: <20261213121629.415179-1-vineet789thakran@gmail.com> <20261213121629.415179-3-vineet789thakran@gmail.com> <2026121458-preorder-mockup-3e45@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 02:42:10PM +0100, Greg KH wrote:
> Are you sure this is correct?  Many people keep trying to "fix" this
> function, and yet it keeps breaking real devices.  Please run it on a
> real device and prove that things still work properly before touching
> this driver anymore.

No, I can't be sure. I only tested it in QEMU with an emulated device,
and I don't have access to real hardware, so I can't show that it is
safe for real devices.

Please drop both patches of this series.

Thanks,
Vineet
