Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251280;
	b=nQcZ6q2+oJQBy4U0mqvS1PDVV0ijM1Qstffr8T8eVVqF+DYFbk5clM73/7fDcHLObWY3
	 OzQBG6oegaFcjGmCSd2ABkh95eOMDYEXwaOyV8lfbJbSV0v3S4i16TAQhHxIlf09ZILvy
	 8PYUBqaeCi3FJuaSudPGUprRBCCuKDdSEpkfvmsLlXeV1wZKgxycf68tIBAcPGqxpQ8Iz
	 Tacq7y/eyd6N9ZPr+5YRHrfd3QlS8GVcV7sbvcUMuTwrVef0iS8GHf5XLHNDxSqfv2EXE
	 +SeqdU90EGYarUil8+ZXk8VzxlK4glzk49Zfx3lkaf+zPZn3HRnwh4ZIvS7BwtBA/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251280;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TQBxNU5XTzkJcI7Z1wgrmJGQI4KbX8m1JZeKchb1tUc=;
	b=zoMdlnfL4SAq4KBJg3Qf/Te5VOnuB/uzOP/czZJ2f/R55I2KjTWH+JGOyZM35UUyeK5J
	 YM2/Ai7p4+66H1YKNVxzsVOFNSRgCipOrHB81ft/re4dTXBczhjqTXStohKcxHKcOJOTa
	 aIlWceSUiYPRMNQt+TaxUx8L9nI2UhNetI/T9V3/nuVfkWPAN1pN7TNboOf/AD2AEEHUt
	 knm8VveJWLlBQmxpWdweRedfE+1YHKcPBLtEpbZVsWABmkP3ZXrXU7lLzI9dUMRDgLK7E
	 VQSlxhTbQhGQ/D26HpgrxtaUlQnicPO5Xgo617WW2Itm1icJQ16D0MW+1SiMoi9+k6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=bBJd4eH3;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33820606A31D;
	Mon, 14 Dec 2026 12:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33820606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=bBJd4eH3
Received: from [IPV6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9] (unknown [IPv6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 6D7E05340321;
	Mon, 14 Dec 2026 13:27:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797251276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=TQBxNU5XTzkJcI7Z1wgrmJGQI4KbX8m1JZeKchb1tUc=;
	b=bBJd4eH33dRYI3eIEtT/LrHET42fTvPZbeYB1GCYBg7wJ28vcjchU+AKPsmKbD4dKmPIYZ
	7nMTe2Btze9JXjh29bFHDJDxvRM0c6JYt7hQE4h4JtQnraCyXtd8rt3mFi+wiA3RMdnKjf
	BhUs6Y4GuffBebM0+uP+2BHx2N5pacM=
Message-ID: <a9516b94-690f-4c27-992e-7025427928f3@ixit.cz>
Date: Mon, 14 Dec 2026 13:27:55 +0100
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
Subject: Re: [PATCH net v6 1/1] nfc: digital: fix use-after-free in unregister
To: Yuqi Xu <xuyuqiabc@gmail.com>, netdev@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, Simon Horman <horms@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, stable@vger.kernel.org,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com,
 Mark Greer <mgreer@animalcreek.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>, Ian Ray <ian.ray@gehealthcare.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Thierry Escande <thierry.escande@linux.intel.com>,
 Samuel Ortiz <sameo@linux.intel.com>
References: <cover.1797233951.git.xuyuqiabc@gmail.com>
 <20261214154000.318158-1-xuyuqiabc@gmail.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20261214154000.318158-1-xuyuqiabc@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 14/12/2026 08:40, Yuqi Xu wrote:
> nfc_digital_unregister_device() cancels its own workqueue items and
> then frees every queued digital_cmd. A command already submitted to
> the driver remains the argument of the async completion.
> digital_send_cmd_complete() can still assign cmd->resp after that
> object has been freed, which is a use-after-free.
> 
> Abort or quiesce the in-flight driver command before reclaiming the
> queue, and drain the completion work the driver may schedule from it. Once
> the nfc device is shutting down, do not queue or submit another
> command: finishing the aborted one would otherwise hand the next
> queued command to the driver while it is being freed.
> 
> Cancelling cmd_complete_work does not run it, so a response the driver
> already reported can be left without a consumer. Free cmd->resp in the
> cleanup loop, and free cmd->req for a command that is still queued and
> was never handed to the driver, which is the only case where the stack
> still owns it.
> 
> Port100 and nfcsim invoke the digital completion from a private work
> item, so flush that work before abort returns. trf7970a completes from
> a delayed timeout work and from its IRQ thread. Suppress the timeout
> before invoking the callback, so a timeout handler that is already
> running cannot complete the same command again. The
> ignore_timeout store in trf7970a_send_upstream() is what protects the
> abort path; trf7970a_shutdown() sets the flag itself. It also completes
> a command that abort_cmd() left pending, including one abandoned in
> RF_OFF/PWR_OFF after abort plus dev_down, and clears cb_arg after each
> completion. That keeps the digital queue from staying blocked across
> suspend and stops remove from leaking the command's skbs. Clear the
> driver's command state when send_cmd() or tg_listen() submission fails,
> so a stale cb_arg cannot be mistaken for an in-flight command at
> shutdown, and return from the success path instead of falling into that
> cleanup. Preserve the original state across that completion so
> RF_OFF/PWR_OFF do not take an extra runtime-PM put. Cancel the timeout
> work synchronously after shutdown and before unregister, so a running
> handler is drained while the command and device are still alive.
> trf7970a_issue_eof() must return after completing the command on an
> error: otherwise it issues the next command, re-arms the timeout, and
> can complete the same digital_cmd twice. trf7970a_shutdown() must also
> set ignore_timeout unconditionally, including when it is called in
> RF_OFF or PWR_OFF: a timeout handler that is already running would
> otherwise move the state back to IDLE and let a new command arm the
> timeout again after remove has synchronized it. st95hf's IRQ thread can
> observe that remove already ran and must not call back into the freed
> command.
> 
> An MD listen is completed by the cb_arg handling in shutdown, which
> then switches the RF off before power_down(); otherwise power_down()
> sees a state other than RF_OFF and returns -EBUSY. This version adds no
> MD handling to abort_cmd(): the LISTENING branch keeps only the earlier
> removal of the redundant cancel_delayed_work()/ignore_timeout store, and
> remove() calls shutdown() before unregister, so abort_cmd() only ever
> sees PWR_OFF there. A stop-poll during an MD listen still waits for the
> command timeout, as before this series. Suspend does change, because the
> same shutdown path now completes the listen instead of leaving the chip
> powered. Stable backports should keep that state handling with the rest
> of the series.
> 
> shutting_down is read under cmd_lock but written under the device lock,
> so mark the accesses with READ_ONCE() and WRITE_ONCE(). Document that
> abort_cmd() must leave no completion callback running after the command
> is freed, either in abort_cmd() itself or through the driver's removal
> serialization.
> 
> Fixes: 59ee2361c924 ("NFC Digital: Implement driver commands mechanism")
> Cc: stable@vger.kernel.org
> Reported-by: Vega <vega@nebusec.ai>
> Assisted-by: LLM

Assisted-by tag is no longer needed. Drop it only if you'll be sending next 
revision.

@Simon if this version is still good with you, lmk :)

Thanks
David

