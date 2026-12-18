Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629077;
	b=tzsPcwv0qKU1+tV9tqcQAHTpJI3GfkIH3Vsa3nF25eULhmf0tsPovhufRCTVw1aXE4u/
	 oxuXXKfC5z72FFq/h7cZZOp67kQBpFHGRIrpjfTwDNmXZ5qBLT4SC4aY5ljXcqGL0EqH4
	 iaY+SnG67LWx6T2Barn8+j4qYyCl/szebfg2Swc5Ix6VKotXNozIFmMHwFOQpnYGGFS3A
	 AeCKIAK73tc6Rlf/YMtGxKaTFLLHEt9ajvlmZYc5+laLcL1xLQW5W7O5RQG8WF40l0dIC
	 Yd9INh6yhmMiiajxnpwOWZduFLt7knVe/O2wXGBwbdixxIg9qtxRKNfKCp2rNuNQaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=HDOqkjHqFJ5gXTUdynPW3bSYKu5W1fVj1tHq+E3PcF4MYFa6P+NBfRThNFPO7FJfS9yG
	 gdwwrsavETWnO+GKUrqk6B8XNRgHLCUh+qBX3uBAuWm+/Y5Ye/YJ0/WtZD2CyG8F1LS8p
	 ifQ7+PfmyE3DWAs5DdgQLHWUnu2WVOH2kyrGHLRLNI24aq1oAf8Typy2Cfs2YMw7x+3qn
	 tU2llXPVdgOAukp9o6w6h6kzHGp7TNPQIw67ZTy0bJdZ0ZanV0WCILBP3DDJDU3o4176W
	 lfIFPaY1TLr5e1JKYqQJcZzM9itBY3iWhuBDG8R/Q6rnuXxX0ZUJS9xUiVn7y/8K7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703E1606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a192844so356942866b.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629075; x=1798233875; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=R3ZVvfnzO8qAdsDwYtQLOCKmepXLXuxppSujctg9C2vt4l+RGKkWKcx7DGZky1Vyk+
         u479fpcylMFOePyYaL6ouwEF5J+v5Fjk3tQBVrF8DjtmDSc9laUlrzMi8qaDPx3CK6N3
         C3q9gu/JyrmCa4n1iMTu5DA09mbMC3a97kAT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629075; x=1798233875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=Mxiy4XLYfaow8yJha/dIXMTXzJ5kQ1g2aFFe/gz5I8IC1F+F5AARf9QKa4MS3V1ZJN
         d46LhzNTEzfhV+AN4CqfLl+QO33ELtq1Xp7A09CmWlvpmKoufi4a/xb9yViC4omiDVZ8
         rwMQY/2J5OCdKbr0vgFVErsLzpHKhw69mPB7WD+FnodoR3X8x1z35MhX0oAbSK6dWTxx
         ZNfaJ0y7UbXUFKqDhT53sSK1wrhFc6gMCaslxacENKKd8R097/wlPi8NMQ0w6XAO6717
         Dn2HYfg5AQ2oz6SOyevvbeo72M7ytOr8QEkLVtX3zgc9/4WjyokFztvIuveibXuzUAG0
         ERLA==
X-Forwarded-Encrypted: i=1; AL+hErHQE3xXnrbOjVMVGjtdrj+vr3Bhs0wcKy88Cm3eMGeLKaPnG7s4XcQjxWqIIqEBR9HEgEAFkzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF39CCQWqBEcxCp8DH2VlGAGGQD/20Xt94BLp9+eGcmzu/Bw5Vc
	4oG8kWSPLNRB4xXRD1hYuakDnVj6DPUeo6wRVFIQVKBNfZ9/l0w4cUql4kovACIrcUpNQi+fyeH
	ml7cUtxI=
X-Gm-Gg: AZFdTZflt4HT9CqPzzzclA/PcY9p5e0bVEmxVPBCI0o+knGzcc3KQSOmguw45giavAj
	6/bxupIPvnuF4O+iX3e+2cPVDPHlycTvIkiklPIPXcoG6lLNjWLq36KintQgVqCV7ztbwjtQ15Q
	xLXhteS8AXx+CfN1rQ4ILaaDQV/ETJ+OME4X8PNaRgrnyjQ6nBw/Ms+n15ZGS2xiS1zXb6W37r1
	K5Q6RJROGrOdOqranJoOIzA/OJKc2CdyUhSixZ3kn5JTzIDNFvpus8/SxHBv6OuFaAKnC6sECbV
	HmU/2c6IbhfnIGqdz6byT00yRld5IHFzb4ejm73kn1D/ltzb4fWx+t832vk3fKfXaMeSwnaKH2o
	LsHxY/n3NjSjq0lmb2p0Mp0pfA3+RPwnJXyQLzM+cQUtIl32wP1QK9tO0SD6KteDWBXFM0WogDU
	GW2GTVUBuiCc0A3hzm/07Auly+sUTrCGjo/+enf5+rVdBHXVkhzY0dnxwZxNQZRQC/twtpb+C/j
	Bfzl2LZId1Bz07OqivAH3Znw9pBaFGGmyDsd5y6Vaf8mnP1qvSaChQE8cpjb2ziQDtsplW48Vwp
	AnxtW6iJQVSv+TxQm3Fbn5CtxXkpxubR6yqn6aj626x9rioNEgBD1h1l8Q4xvJ0BEZTM+2A5sdS
	aPc+Cr5WwGU3LkkUkomc4UIrUF0zbTlJygMU+2TZvMg3Zeg==
X-Received: by 2002:a17:907:b041:20b0:c59:97b3:e30 with SMTP id a640c23a62f3a-c5997b31349mr6829266b.40.1797629074859;
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com. [209.85.218.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm283058966b.80.2026.12.18.13.24.33
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5235be7be9so345031566b.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEgwNgnAQJxr9Z1UQaoTYdJEnPh9UA9TkqdDcfqT/PODZfZBPXeA8M063ous6Klzxh7nRDbt7g=@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
