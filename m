Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575246;
	b=tf5uIeOztEMUyryE6gq/hARVM/ievy0wQx+fhWIoJx2zG7pXP2C9VbGfUNkPC2Jgf825
	 p0LcvesBWmI2QLdz454F+iL4w2GeSFk99D9JH52VomOwhNPZciGOf6I4v/8vym1c0DhM1
	 VufLlvXYsXOoMghb6b3/Pre9ZWz9ISH7S90wiD7WVkDGcXzRU2xQDV6+G8Nq3OSBMln84
	 OUVIyx81tKZfO45e4+fwixHicESYbHAz4zQ8id0hIoFHGkEUYt+EFJxEl/oEKBwNt74Ia
	 mlipQfDEly13QkwM8phOysGRb4V1uRF2xYBJQrTotXrpAZZ2MeFytZ4BMlajEMTO+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575246;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Date:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zNDxhIJqq9h/226SSOaC2hQv6V825H53M9MhcuDcr/o=;
	b=4BbX2fMYtBHpx0DELgugl9PePAFWzI2EIDU12mOiMju8Cfw0FXHJaIVP/+xmObaKWscj
	 +T32oFhaZ2gxkjlho6x5WJGAgUyDAVPdLt/5VvpdWpKdwXHyccpJG7eKM2WOF8i77uPkA
	 hY4KOxgZNJt6zAPZLdiZjMvzRBwnRgM1hTHgkfDwU59gWp7vfM+ALYE3o6mXbset4ZC8p
	 7uTMOz9P0NJEw/4vamWFxp1Zf0cTbb8Kqhc2LCX0UjaXuImuQEoKIct4R6KvAI1WYPJrW
	 rENp8SKHj3p42OAXp9vcPyNgX8gCUx7BYkhK0hJ0251/NFxsmU2anEHiLLvFspVIWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25059606A31D;
	Fri, 18 Dec 2026 06:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25059606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	In-Reply-To:References:Message-ID:Date; bh=zNDxhIJqq9h/226SSOaC2
	hQv6V825H53M9MhcuDcr/o=; b=u+kATp19Prpe7hnRXGc+/PwCZ8nh/tdUSKrpT
	wF2wFS/E6wnxlvf7ArqVnshwbGU3VHGNtCksVWb5lqNTNboUALZSatZ9s0VH+W9g
	CB2NoSbIDg3DrtWEI0qCBC3FIv4G8i5mx4soDhodJQfr6ynGyBlhhs0NYX1FVDXW
	+jxPSI=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDWfaA50iRrd5EIAA--.16605S2;
	Fri, 18 Dec 2026 14:27:07 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH net] net: fddi: skfp: unmap RX buffers only once on
 queue teardown
In-Reply-To: <179756128028.3303.13128497819415981468@kernel.org>
References: <179756096374.20816.10042392164559759538@stu.xidian.edu.cn>
 <179756128028.3303.13128497819415981468@kernel.org>
Message-ID: <179757516591.20816.7120107469616740880@stu.xidian.edu.cn>
Date: Fri, 18 Dec 2026 14:26:05 +0800
X-CM-TRANSID:BrQMCkDWfaA50iRrd5EIAA--.16605S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYK7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87
	Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACjI8F
	5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l42xK82IYc2Ij64vIr4
	1l4c8EcI0Ec7CjxVAaw2AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r
	43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	WUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU
	etCzUUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQULCWsj9gF0SQAAsE
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

> - How the issue was discovered

Fuzzing produced a kmemleak report in mac_drv_fill_rxd(). Automated
code review during the investigation flagged the extra unmap. I
haven't established a causal link between the two.

> - Whether the issue was actually triggered, or is only theoretical

I reproduced the extra call only in a user-space test with a mocked
DMA API, not on a running kernel. For a single skb, the mock recorded
two calls to dma_unmap_single() before the fix (0x1000, then 0) and
one after the fix (0x1000).

Thanks,
Shuo

