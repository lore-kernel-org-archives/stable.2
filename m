Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041780;
	b=KV7j8PWUIum58D69eYMiba+MSnTS9UigxYqLNWLVwdn70xt5dXLOsbo5rl9b5UZtp/Vr
	 FAFYqP4xcLiw0+wH7bFG49ad7lCDsQR3890BuYQH1dei220NXvXKkkeVZGfmDr3Jvxfqz
	 IDfGg82ZjFXuPZvP/tkvUutlHxg4ra5qez2S7kjnpEg/MH+ei583IG/ZZT3MIpo9V7xDX
	 YMuLk+ubpkzmLY3OaQg7iZ9tOitHUBklUIjIzY5ww48v3VrJ17Pfuc7p9TMGYv/UkzUMv
	 NBkVjUFr1gpo/QbcaWo+KjKxeEWGvoGP6sJ2pdEl5faWQ50VPG6phP16V6QBqv8QhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041780;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kAvUfOfb2na3Vz3XGFAPdeBJ/sBhcEp7kwlFxm+WsB8=;
	b=dDXxvR/rPEU2Koyqv8lKvKQtMcMfaOJVl2NYIaLAt3auoH6DGQiY1QTtNr8iq+fdBy+X
	 S0BcpjBqaQRPy8yLGJYdvgzusD5TrneqpjqkbV9cpmsp5bmg1lB3+wuRNjVyKz6M2vj1t
	 ib7bDHGmydg8Gtlpd/Da5WuIufyj/bNZ2V1ot2v7B1ja2MsfQ0SrCbAPKQgobcN5GPimK
	 8ylGKqBzKMW+deRTR5H+DBImetPaSdzK/PjFiM9eEjVeClMICjEjZ9pVzdHvu/jk8m1/c
	 h6InjNySni7R1uPjVO3qUSEQmGD8ALIHhQqRWV99RNh2pntPdkeCvfMHd/jQT4zunwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9966C606A31C;
	Mon, 30 Nov 2026 12:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9966C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=kAvUfOfb2na3Vz3XGFAPd
	eBJ/sBhcEp7kwlFxm+WsB8=; b=1M6uBO6xYxEXLwPvv4059xXcH9WTEVH908YRk
	vLwgNlcY/sWhHwwH7yr+nYAO4EndevRk3PywT/HQaDxitg15VFiiYGr/z0u2viec
	Ui5ZAzF9voSOfmboZ3Zn/i/1Reuqu6Tw7ZpgQJ8jcc6L6Hz67WbHumX0eh9NEOrK
	iKy7IY=
Received: from [169.254.33.71] (unknown [113.200.174.31])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBWnwQjbA1rREJpAg--.4556S2;
	Mon, 30 Nov 2026 20:29:24 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v3 0/3] USB: serial: kobil_sct: fix write path races
Date: Mon, 30 Nov 2026 20:29:24 +0800
Message-ID: <179604176488.26296.7937793293657282632@stu.xidian.edu.cn>
In-Reply-To: <aw1pXPpznn7xBScv@hovoldconsulting.com>
References: <20261130120548.8509-1-25031212351@stu.xidian.edu.cn>
 <aw1pXPpznn7xBScv@hovoldconsulting.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:BLQMCkBWnwQjbA1rREJpAg--.4556S2
X-Coremail-Antispam: 1UD129KBjvdXoW7GF1UKrWDGFyrXFWkCFWxJFb_yoWfKrg_ua
	97WFyDGwn7uFy0gF13GFWDurWDJa4qq397Zw4UW3s3tryUAa9rXFs5Wrn2v3WrX3ySgrsx
	Kwn0qw47ArnFgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbakYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jr
	ylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Xr1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxU2Ma0DUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUND2sMP9q4AAAAs8

Hi Johan,

I'll stop. No more revisions; I'll leave v3 as the last one.

You're right about the provenance and testing. The warning was found
with a USB fuzzing setup that drives the port through an emulated
device capable of delaying or failing transfers; kobil_write()
resubmitted the interrupt-out URB while it was still active there. The
series is compile-tested only: checkpatch is clean, it applies with git
am on v7.3.5, and kobil_sct.o builds with
CONFIG_USB_SERIAL_KOBIL_SCT=y. I have no KOBIL hardware, so none of the
behavioral changes have been run on a real device.

You're also right that the analysis and patch text were prepared with an
LLM assistant; I reviewed the result, but clearly did not slow down
enough.

I will not send anything further unless you ask. If you would rather
drop the series, just say so and I'll leave it alone. Future submissions
will state up front how the problem was found and how it was tested.

Thanks,
YuanZhe

