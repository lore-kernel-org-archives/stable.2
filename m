Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859881;
	b=TOLOEIogVdo8SUa/R2m7uY3eRdilS5grLsiWX45bJRrUUUT9l2Pj3EOSJB5+7n1WMdLZ
	 m9A4/gSORZGKKNbXVIKSNa7sTKXgBYOCN4s1J/KWI1sfXXRBSl4UPJMQEAFyFBItfwjAz
	 NUx5Q2it0/uo6iGAmqZrp567GC2rHOm83WNySPdyXGsYsm3DnS21YVyV7PyeMPZNY6J4u
	 I2rUgLTeZlvTziTgV75rnWwvl6hZoz2fvRKa7CcXPjXoZDrp3EVyCXIWbQzhUwjhhcE2j
	 JIcWNyte79+jIBtzVLgeyQ4XUlQplrkZWVArCodcQrmckbppgwdGTniIWJtZwxb12lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859881;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=W1GbGwy+srCC7QXOatCvdPlH1OPQLXcwTMS7VhkNIP0=;
	b=XwSkOynDEBIwigsPp3Z/wEVVTFvSKRFdSBv9gSFbwjbZ2p7Kzxz21Wx4pNXVY7d+UvXK
	 Ys9+3SstTRf7f+ubsCLy0pdlRyQz4lfrvyGjLBgnZWgbCor+aEoeq5Wf1SH0LMI4tAJUA
	 jspD48Arf1CxwQNrLLjEYc9OJcs6axBOT10zRaMOMm/69bIV3KI9BOfgq+d/w/16Z/5hD
	 1E2S0LH7dzj1tNewnsMJnfqKlxw2fqGNfRn4lk7YQk9po9IPw2cKrqBgDqYa1L3hHrVVp
	 hjjSUrr0KzEb/Zyqc03gAgL2QLzDdUHgaeg1LKOB+GRneukA3AbDZ/1i/69ZS9fPCrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=NeeBHc2g;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70F7606A33B;
	Mon, 21 Dec 2026 13:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70F7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=NeeBHc2g
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b4157b7;
	Mon, 21 Dec 2026 21:31:16 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: fabricioakio@gmail.com,
	srini@kernel.org
Cc: gregkh@linuxfoundation.org,
	bjorn.andersson@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Mon, 21 Dec 2026 21:31:16 +0800
Message-ID: <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212105538.1061143-1-fabricioakio@gmail.com>
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn> <20261212105538.1061143-1-fabricioakio@gmail.com>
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
X-HM-Tid: 0aa298cc9f7b03a1kunmd17dc685fd297
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUhDVkxNQxpNT08eSBhNSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=NeeBHc2gv7kVEBsDy8wSuQF7ZMEQWwBkfzBXvnIP5B/Q1ofmevNoe0iM62RH89Hs1CtmjfB8QS38SviSoJNhjPDuqq4Wk8WgIqJWEOw77qr9SBiLgtHw/LvjWIkAxZLQs5rDxHc6JFDsf7ISZLlpZnmSSgZdmyUsyMRhSjaeHcw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=W1GbGwy+srCC7QXOatCvdPlH1OPQLXcwTMS7VhkNIP0=;
	h=date:mime-version:subject:message-id:from;

Hi Fabricio,

On Sat, Dec 12, 2026 at 07:54:55AM -0300, Fabricio Akio wrote:
> This came up in the review of a driver that is not in mainline yet
> [2], and I then ran it. The NULL dereference the Sashiko review of this
> patch describes [1] happens at an ADSP crash during playback:
> 
>   1. qcom_slim_ngd_runtime_suspend() calls qcom_slim_ngd_exit_dma():
>      tx_base is NULL while the controller is suspended.
>   2. The ADSP goes down: qcom_slim_ngd_enable(ctrl, false) calls
>      qcom_slim_qmi_exit(), then slim_unregister_controller().
>   3. A device's remove() disables its stream, which sends a message.
>   4. qcom_slim_ngd_runtime_resume() returns at !ctrl->qmi.handle, so
>      the buffers are not allocated again.
>   5. qcom_slim_ngd_tx_msg_get() returns tx_base + offset, and
>      qcom_slim_ngd_xfer_msg() writes to it.

Thanks for reporting this and for the detailed Moto X4 trace, and sorry
for the regression.

Since commit 177918ccb90a is already in mainline (and queued for
stable), I have sent a follow-up fix ("[PATCH] slimbus: qcom-ngd-ctrl:
Guard TX buffer access across DMA teardown") with Fixes: 177918ccb90a
and Cc: stable@vger.kernel.org:
- qcom_slim_ngd_tx_msg_get() now returns NULL when ctrl->tx_base is NULL
  instead of returning NULL + offset;
- qcom_slim_ngd_xfer_msg() holds ctrl->tx_lock across buffer acquisition
  and message formatting, and qcom_slim_ngd_exit_dma() serializes TX
  buffer teardown under ctrl->tx_lock and ctrl->tx_buf_lock (resetting
  tx_head/tx_tail as well) so an in-flight transfer cannot race with
  DMA buffer release either.

If you have a chance to test that follow-up patch on your SDM630 setup,
your Tested-by would be very appreciated.

Thanks,
Guangshuo
