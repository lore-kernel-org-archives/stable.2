Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429890;
	b=Z42GnY0lAlcwMVGNzkfhpI97ssOYH1Na+TQWm7q9p033Z4FjkMspUMWzSjK86QtW4OvA
	 G6ldqdU3Ov3BrtgatgxDBic4mUMxb0ze7iU5frQG3VQrvSEYji6yFL/8X4+WQaOOiBYP5
	 0M8yP6z/JC/dExKsnuFA445avUmMReltCM9HAh7NQAJYxj1PlrBFZmLDksE0LtjPBMxou
	 OFwXpku/U4YmAelgnfWTcvlzXyQaPSkSOPW5k9efZaqBl5TvRo7++tcqhP8Gqo01BFaFk
	 zdWfiuK9TqGG11SszHQ4C4w6S/TEd9iAxm+9aXrRMxX8ADgn3kK74z6galf4fSxKb+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429890;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=chosyVD/jw92eNXivg5+id+cJB4e1etpyORixZNnK3A=;
	b=kIWcvvRIgB/Q4Ho8jrzTv03SeOmwWEnDUb2Tzpck9g0vj4sFX70Ek2D1BUkaBFKg+3M9
	 oqYunZ24mWZkVhVhHzgabt5jJiWpTPc+oq/K24S3osVYH9A3O2MfuFml2Hpep1gC5ggui
	 0oXBgM7S7w6/MwYbNl9b+VZvoNu10RH4Xk8221jbvxSswvGAOBdtFVhoC1VRXc7CUwBFa
	 nN/NHcXVHZcwyRK6zPYDb3gcp5hRR/7uaZiFKYP9SOo+s7mWIHDKT02zEKFjiVpqTU8+w
	 i/4c6ubjq/8WHWaeV2TUAiIzTsnyOK26OCBsop/7l5l6EIuXi7jVMUl54TdB3TWc65Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=BkCwZ4gP;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1FC606A32C;
	Wed, 16 Dec 2026 14:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1FC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=BkCwZ4gP
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 712bc37d9;
	Wed, 16 Dec 2026 22:04:44 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Lee Jones <lee@kernel.org>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Samuel Ortiz <sameo@linux.intel.com>,
	Milo Kim <Milo.Kim@ti.com>,
	jianhao.xu@seu.edu.cn,
	stable@vger.kernel.org,
	Siying Cheng <chengsiying@seu.edu.cn>,
	Xiaohan Li <xiaohan-li@foxmail.com>
Subject: Re: [PATCH] mfd: lp8788: Free IRQ with the registered dev_id
Date: Wed, 16 Dec 2026 23:04:37 +0900
Message-Id: <20261216140437.1571218-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216132605.GQ87716@kernel.org>
References: <20261210032111.360429-1-runyu.xiao@seu.edu.cn> <20261216132605.GQ87716@kernel.org>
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
X-HM-Tid: 0aa27f2b75c003a1kunmb72fd26b54b8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGh9IVklPQ0lJGhlCHk0dGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=BkCwZ4gPxHJaoBIKiZjymNo1V3fpwug5/WG9edDDDsQBiKigRvl1FCR6DtC0QOqurIs0mVzsL5RVUx+IulwNHXni34cKwlXL13eTNF/qt5b6KYvUEThu0/7d4OCHZz85VCJrnM0ZwQ6r0ZsOSS9ClemKY+l9Mcx5ZdlQXNkP1h8=; c=relaxed/relaxed; s=default; d=seu.edu.cn; v=1;
	bh=chosyVD/jw92eNXivg5+id+cJB4e1etpyORixZNnK3A=;
	h=date:mime-version:subject:message-id:from;

On Wed, 16 Dec 2026, Lee Jones wrote:

> Wow!  Did it really take 3 people to create and submit this patch? :)

I found the issue. Siying Cheng and Xiaohan Li are junior students who are just getting started with kernel development. I asked them to help validate the finding and assist with preparing a patch draft. I reviewed their work, finalized the change, and submitted it.

The patch itself is small; the three names reflect the collaboration and mentoring process, rather than the number of people needed to write the changed lines. :)

Regards,
Runyu
