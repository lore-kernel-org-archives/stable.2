Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660517;
	b=I8AuFqyG3YB6I1/y7e9z/uEJ+rhYT9a+WmNy4g4YxuYUDXYbLWWdhNxU9U2V5kk+dFkJ
	 +tO6fyffo7stVWqhcbETL1iDAmy+iYloc2F6pZ06p5BVzRC0eZ8flQCBi17G00z95DIp3
	 JEmvBIyN5aJ8oNRswMecNHkHxbQjJHAmIHJAwhzVKgN/XBUukiqYnpcE8lbN3xyyEvW9t
	 WZv4sWLXgq3YT5HbIFjIvXzobh/EfAD2EHB13NxCLFWSNX59rZS/GM5Fud+rs4k1DRMFy
	 YTJ342MXrEaclSJJ2RZGo0Fc27V+eage5w1F2DjKGVxeGmCKoQrs0wyvv1RdKQxJSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Qsn9/tD7eVTryuDAIxNNxv/TSAuJlsD+eoVCSnE7to=;
	b=Xm6HIyXIcFSVJwGsDYPv02cjRmZ2VOJ7QPJqgmdr7IsibVzGUmLLMPUlQxRzbEWMvF23
	 OcWa6pcZ0zWEUXi6x23q6DVErIU360GXEzFyj2fWe+pkkAKhgx07/NttFRkwvoHZBmY54
	 /CyEZHk3atMiIzeS/p3+gvp1bfrdhtlHuAEVWL9LAqNvIori5Nvu+AVyvcVygnHHa75Fg
	 60hGQWfOqDoUylvJG10lM5CE/pYeMzH3d6MkJZTjmLsqr5QdhMfLqQPF70hfN1BRfxX9x
	 cUYxNzyEO72m9oUxaxzJaXciTqhYWn3AGiTPYp551VacsvyZDMWMFMKHpsalyXipplw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG7CoKq0;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1CB606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 16:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG7CoKq0
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c52748f6330so379046666b.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 08:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660515; x=1797265315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Qsn9/tD7eVTryuDAIxNNxv/TSAuJlsD+eoVCSnE7to=;
        b=xG7CoKq0Ij55JsVvFnBapBoUrd1Dc/Tz2M9/8xfMu1ZLNSanJLfq+EUbvAunLdOYPy
         nvUbte/NWZZsR9eZCFYtxevnRBVu2ExjVCdlbKjsN9wV/cxOy+sEF9Lip8bfQtk0fFpa
         uh6eDyAz6U5GZDwBatYEwhm+WaQzGVBpJ566Q7OBduMOXaGgIfdchbec8TWyRfm7YaV9
         Pnha8CSKpzC3gEmBy9SdhnnSWWDjEj4E4bHoj2ZVfN3lZxRJt1J7uilHOil2sXtcd06X
         nX3GkCbd36+coU5rDXAW5NCDJqKWdnTtsATBU7WvInL15CR1JveK0/U/aV8nk74Jh4u/
         WpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660515; x=1797265315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Qsn9/tD7eVTryuDAIxNNxv/TSAuJlsD+eoVCSnE7to=;
        b=2Mp1G4QH6dMyN4bb/Tl463mllPdTb6QKCLu9CoJlIHemo6PAJkqUN4ZVSJAoJfuZdT
         O4LqrKxSvJBCjIIw1+cnnefEpvG7hLDjYJAuUXhfK7NC51aFhTYDuQpUthykpy8kq9Ne
         jCDEbfGeDgHwLFZnCuyA2Kn7a/KpQtamOXMEDEmFWwNPlV7yuFWpp0NPJzwipnFRFKJZ
         TGResGgo1om5v50a+xOR/YpklbHpO2svLVaBkWviDR4o82/In4WWRhkevQtc4UEBH9uG
         kbL/+2ltkHLcJY4bVRaH/WoLueQuHjISDkl4XqGEBkO3zM77NG+d7OZNCRgBTkX6OC4U
         +iwg==
X-Forwarded-Encrypted: i=1; AL+hErFoNX0TpFe+Ud8KiTn13ZUMRq1GY8JlXWagjunRcOsNpB8UamBLjIA7Vvj3i/sc31TjUtzEX2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/h9SkrPl8Yv6htiBM5QX3TQcek1lJl2AyYXSNgxzmXEvBQO+Za
	Ib3yz5sork8YSVsYWu8c0lOM1FQ3p92s10eDWkRC+zUgceP5gKx+gsPE
X-Gm-Gg: AZFdTZdK/8YvDSWa5ozloFsHvxbqtfxzgImhNUWSkhN7KYsu7WapNbCb9tctoIIXK0x
	GNLHBVCu26luVcStfSpeCCZ+TP88taIWaaamv12aGvgqfKQCESjEuJWtpuTxw1nBuKqMZimB1Io
	/GrO/afh39YnwQzGT2ivM/WCSk1KIhvXjgG9EJyn6qPAVSO2VKXxAh6s2mtiQtWuXgj+57qHYX4
	EDByOBBbiluugwNHMIiFsW5Rr/ADY7ArfyX8f/WTg39/u1FD2MUMEiM006gyTpjUOat5OdGcwSH
	aHKbV5M46J0aKw2wQWrZoBFDIV68os4jm7l5/RVHV/n0ZvTGK82AxNJQrc2Wmv/6sq0OJeBbWGu
	a17YM0RR28fbSt11aqy+wPvmXA0tN+MLOAm+itShND9UAkFoN2pa8GxIlydqc8hiynbVaAlTFr+
	yHl6BQm240iu2n+XchJXwAa5/SEEKeIb9IJ6jdo+FQ9YO9GlIVLgIAvODdth+DrUhAFsO1r68/p
	AIVivq2fX/jSvfPdzwVuLy8EZEdY53HVetJD1bCeF5B4CxTNivSYgVxbUbA2q0oDNUqq9EVCIp6
	5viZnVWHiRRC5A/1wa3skyXb4Nozfm3kB7bpvnpXzvoBCi7C6yKN/ipVXHYrheTfG7CM8vdebvL
	UvUDfQN/18RlrnqqjjGqSq5+IweSi6naeI4hMAoZbEOldDvJdj2BCKZVIP7OivZPUgvSDecQSmJ
	w6Zl7sDmZwQAX0FVmHpgDYevdULt8bl+Zbk3rgh5T91SQpNHJmYMhH30G59x/4da0KXtCh46h92
	YqVv9wvo5g=
X-Received: by 2002:a17:907:73c7:b0:c3f:7e8:235d with SMTP id a640c23a62f3a-c5261a38b90mr686902566b.5.1796660515068;
        Mon, 07 Dec 2026 08:21:55 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64dfe3sm437234666b.84.2026.12.07.08.21.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:21:54 -0800 (PST)
Message-ID: <a29475a0-c270-4b4f-a312-374f00640fe9@gmail.com>
Date: Mon, 7 Dec 2026 17:21:53 +0100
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
Subject: Re: [PATCH v2 1/2] jfs: drain lazy commit queue during unmount to
 prevent use-after-free
To: Tristan Madani <tristmd@gmail.com>, Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 syzbot+c244f4a09ca85dd2ebc1@syzkaller.appspotmail.com,
 syzbot+885a4f3281b8d99c48d8@syzkaller.appspotmail.com,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
References: <20260501110236.43226-1-tristmd@gmail.com>
 <20260505123330.2822833-1-tristmd@gmail.com>
 <20260505123330.2822833-2-tristmd@gmail.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <20260505123330.2822833-2-tristmd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Tristan,

I tested this exact revision against Linux commit
5d6919055dec134de3c40167a490f33c74c12581 with the KASAN and lockdep
configuration from syzbot report c732e285f8fc38d15916.

The unpatched kernel reproduced the lazy-commit use-after-free after
24 seconds with the original C reproducer and after 20 seconds with
the original syz reproducer. With this patch applied, both inputs ran
for their full 600 second test windows without KASAN, BUG, panic,
lockdep, or hung-task reports.

The patched kernel also completed 1189 read-only remount iterations in
605 seconds, covering jfs_umount_rw(). A clean mount, read-only
remount, read-write remount, unmount, and fsck loop completed 370
iterations. The fresh build and W=1 build passed. Coccinelle found no
report introduced by the patch.

Tested-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

One detail concerns the c732e285f8fc38d15916 syzbot report. Its
original crash has the same jfsCommit to txEnd to jfs_syncpt path and
is fixed by this drain. The same syzbot page now also groups later
crashes in write_special_inodes() called directly from
jfs_flush_journal() during concurrent unmounts on a shared log. Those
crashes have a separate log->sb_list lifetime race that this patch
does not fix. I would therefore not use that report as a Closes tag
for this patch alone. The relationship is still useful to record:

Link: https://syzkaller.appspot.com/bug?extid=c732e285f8fc38d15916
-- 
Krystian Kaniewski
