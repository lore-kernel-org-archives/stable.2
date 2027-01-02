Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873529;
	b=SKJwAjZIhpijJ3lgVvUsD0DnY+t9BHk17/Lz/rF8R9GOUsDkaYl683sEITEVI/K7pVGZ
	 zEplnfq7+F1OCY7XZABYDIFQo858hh6DHrPxlnJjoHA0LR9uOT2TTIioZwar8WYKZVkGv
	 Hig9k7HuTwj31wqvCiMezZvVnASQYAwrf6d2Je8UZ0McrhsTRIlr4zh9Amg9L9025shAS
	 X0hqx5yPgpSftzTSLAHheC4hapG9AGNnCs9sHhSKaKOHfBeDjLr+FtrQJUlZxvpxLzIT6
	 3KGP/ZzVjLWHGp2Vu0GC0eQ8MXaREFz2pUV/lRs9ZBt8BeQ3027PvhslzARADGMcQvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873529;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7mbTpqquIgLA9kMKSxfbkbwBtNxfDUFAVoxJgvwt0MM=;
	b=mAZL73dRZx4T1v87CTZx7QEtGWffh/7TSm196Xc65yTPnzuyyNxcIt8I1ql72Niz+mAo
	 0cxaTvtFX+TsCMDBdgQXk7OXw5w+2Nvg70Bky0oAMwQR6wVWL3j5ZHvc7MDxDfsn1J+hS
	 O9DKPvbs58VjaEToeDdNocj/CJxISZY+WtwqD80Ts9lnVk3UuEjQ4vFg56C+8KrZuMLP5
	 eqAsReBXBPzHHw9gFSoov2izXOJelKR/JLGXnHsxN5i6m/0BmKeJPXX4ybFd2Zyw1FzJq
	 bJ4b4VYry0D9raDR83GtrrKJmqXvo+MUrODuCiy6DmmX7bEoehG2CVVe1wSRmdewXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aRAOkqIL;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC04B606A31F;
	Sat,  2 Jan 2027 07:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC04B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aRAOkqIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=7mbTpqquIgLA9kMKSxfbkbwBtNxfDUFAVoxJgvwt0MM=;
	b=aRAOkqILaf2cmJWu+9mRUI5Xx60gQhmHYEJefCE2b5gOYX6jk9BukrsbN0fzJ4
	HMai8HKpBkrVYMUeHxeT/vL4Idd+vIKYwcDYPFuOvaPISlqVy+WRhaokERTFuGoA
	6PZ9JE+CkJswsq5qjTWpD7ZJJf99ZO106H2KEM1AoQl34=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDHf2CmoThrSXjOSg--.47559S2;
	Sat, 02 Jan 2027 15:05:11 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: gregkh@linuxfoundation.org
Cc: krzk@kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] w1: use sysfs_emit_at() in w1_master_attribute_show_slaves()
Date: Sat,  2 Jan 2027 15:05:10 +0800
Message-ID: <20270102070510.3202064-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2027010102-estimator-duffel-102e@gregkh>
References: <20270101140402.3171297-1-junlin_0118@163.com> <2027010102-estimator-duffel-102e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHf2CmoThrSXjOSg--.47559S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw1kuw43JFyxZFWUur45Wrg_yoWDWwcEgr
	WDKryDZ3yrGas7Grs2yr4kKaykGF43Cr4DAFWSqFySq348ZF1Ikr4qqrn0vF1xGFW7Jrnr
	Cws5X34rKrnF9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8UGYPUUUUU==
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+Ad6Dms4oadHNAAA3t

Hi Greg,

Thank you for taking the time to review this.

> But it's impossible to hit this in a real system, right?  How did you
> duplicate this?

You are right that 256+ physical 1-Wire devices on one bus is
unrealistic. I reproduced it in QEMU as root by writing 260 IDs to
w1_master_add (which does not check max_slave_count) and reading
w1_master_slaves. Because vsnprintf() rejects size > INT_MAX with
WARN_ON_ONCE(), it only triggers warnings rather than an out-of-bounds
write.

> What uses this file?  Shouldn't it be moved to debugfs instead if it is
> only for debugging?

w1_master_slaves is documented in Documentation/w1/w1-generic.rst and
used by existing userspace tools (such as w1thermsensor) to list
attached sensors, so it needs to stay in sysfs.

Given the root-only trigger and no memory corruption, this does not
belong in stable. I will drop Fixes and Cc: stable and send a v2 as a
plain sysfs_emit_at() cleanup matching the other show_* helpers in
drivers/w1/w1.c.

Best regards,
Junlin

