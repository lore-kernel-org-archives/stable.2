Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608747;
	b=me3rlmcHwtlQmxw2SnEc39DTUhHxvUd7aySNEczDfLds5+Wo3b7SAMR9Wf0JNpAbvsxj
	 04ZCpo5dBHqmyxO08YJhVScFSc4Z6uijoxapM+Dt1P2TPHBQrIc9/ddkAGn5uiXgo2f2V
	 pGqFJPbt1Qd0eCn/S4NcRuRwf7e4egsOMZM6dU12vvrXgtt6jOlhtkoui6czdpLu1mrAd
	 8IYoOIDmW/4iD/KBvXQT2KKycMQ8lOHUYUqzr6vyfAoslpAk6G/KpEko2PxtXGkYdCyB5
	 rIU0sPCKQMVJXvs7eJ08izvYxAaQ6oYb71KUG+nGrc+/4xOQAKqsC2H1W/qVn+xkwwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608747;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=LEfvYbIHVrHIfOJK6o4O0XYCJ3vd7WJfgkshyAgPU4U=;
	b=Oy4QdGm+NwE8OrDINKoymFj+sm4NAV4asjaROlIi0onNfL4SpNUkugxv+b7PvH71b1Fu
	 E/fxUceXijsXCBxtg3RNX0x075bt8YaqvuMZD7s9NfIzaKeo4RDEI7OAYy/X3aeTSOqhL
	 qj23lTerncpQShBzr1sgzZGMjRf5Rd21fuWnRV7tU4wNaAKgxcp6WPh0BR/GPsXHBGMDC
	 VVC4dA8+mvS+07Lm+lAFwHm1Rr9im8e1QP6YF+29I8LeQFgbl4/kJbA8xRp5D57tYPpLt
	 b3coYAL+iBWE5KdV6sFy4C+MLd1Kbct2mIIxWzud5OKSQMo2ROMIA8/40ZDIvJ//pkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QpEVOl5+;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F84606A31F;
	Mon,  7 Dec 2026 01:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QpEVOl5+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=LE
	fvYbIHVrHIfOJK6o4O0XYCJ3vd7WJfgkshyAgPU4U=; b=QpEVOl5+lscoY9k7lS
	1qwfzzY/FJQVsy88X5rYHQhhVmDUEDRzzmLkQt7AwBjrqYP/7UO9D9iUZOeQJlst
	O5iPWmwQ0PuyhAOIjOk8EyjjQpkQV7Q5zNxUdbTf+X6xxfDwGO3mXDAy54OHBhOE
	BGGuBPu/q7Tkq6xasQ7GfdIJQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3nx6+EhZrFs6MMw--.22654S2;
	Mon, 07 Dec 2026 09:58:23 +0800 (CST)
From: Yang Xiuwei <yangxiuwei@kylinos.cn>
To: hang.zhengyang1010@gmail.com
Cc: axboe@kernel.dk,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yang Xiuwei <yangxiuwei@kylinos.cn>
Subject: Re: [PATCH] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Mon,  7 Dec 2026 09:58:18 +0800
Message-Id: <20261207015818.196777-1-yangxiuwei@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
References: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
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
X-CM-TRANSID:_____wD3nx6+EhZrFs6MMw--.22654S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUeuWLUUUUU
Sender: yangxiuwei2025@163.com
X-CM-SenderInfo: p1dqw55lxzvxisqskqqrwthudrp/xtbC6h8UpGsWEr9UzgAA3P

Hi Zhengyang,

On Sun, 6 Dec 2026 at 04:21, Hang Zhengyang wrote:
> Mark the request failed when it completes, based on the final result.

Reviewed-by: Yang Xiuwei <yangxiuwei@kylinos.cn>

Thanks,
Yang Xiuwei

