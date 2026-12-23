Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056889;
	b=Uw4NeQuzUNvCafOMH64tAQPK80SHgmYtXbc6bm5wazIl75Fr5Qa//fVUvk3hRUJNpqSk
	 SFYl0tCo33FoMq3faLcG8RFp206cdnt3lZMyMv+jOX+tkQ/mxBpb+VRJkIwNioW1erBBX
	 0jZKbkO8s8qrjXoduUU4506M2IlWgRzEmtDw1B3B3+o/2z2KPQFpMSphRS/6W5hGu5Y31
	 TO1T8j0v8SRYto5hepoSLY3OjQsgwpISs5w1O1wsE2JOpYR2aKqrTj9s64LZpJLkCv4GJ
	 4aNwrPDa7OrjSo9sAcSZKRM9MHAPEDH8aADR0u58wPyWCne4hh8cQ/49sRVR7lXzAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mUR7V2PQtgVpUFe4m/EnLoWJ0MXD1Ln54TzKjNOYvxo=;
	b=PXHif/TzR99WK4tTJ7wSQtWCfmvuWxAcfdn1v5ytZf5j7ggW8lb9wxnixoCOx06T7S9Q
	 UA23MdVxaHufUA+q4SrMr6pA4TOF/QbJDBn3bOZgZfRfIjtfkuNlWI985clYqoEyFKw0e
	 CoK/SHSGHUNGefosCkKKecjSpJIsXfoBxS96EFZoV0CAZZXfGnwWPwVxAhQSKyTNwRrEi
	 b6hqzkeS9ZQWDZ7pnB1FZfKDhWlMin/SGFoLB9mqbsKNL+Rtq2nyeLsbBYpFkzt/VZJ8r
	 A/3jB0dZKHUbiCo7bwo/FjaObbdHXREpDtAYb3HHspktdAsoFN+ZHbtfbskRVPSo8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I40PiiaX;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6A8606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A6A8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I40PiiaX
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5608cc01925so24382621cf.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 12:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798056887; x=1798661687; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUR7V2PQtgVpUFe4m/EnLoWJ0MXD1Ln54TzKjNOYvxo=;
        b=I40PiiaXOeSO0JK7nNJgkBUKWquJAEB9xNzONUI+pEJGxlque4BA+d8r2WdlbFaIWx
         uvdwPHlDCzNemCu17zvyzp3w/Z1tZFv4f3OVaXsghRTDNJPBo7Va5cidhEHpqqVlrN7i
         KuA9eUUx/VkXXrIGJDSBRM5u//Un4RPEItR/JjK+zr+D4GNWeqpae+j3Q44J7izGfO/P
         4+a5lWaGf81D8ET0xZ5VIVhjQvabSLkDn68hPQIz44MohFva9PDrhWABSaOb7cj6ZuQY
         lgwE5LdC1hVajqBQJ/POx0taXjpWpm7p3D6edpda/It/vVgec6NlXoR630jRi35o1Lrh
         hpzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056887; x=1798661687;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUR7V2PQtgVpUFe4m/EnLoWJ0MXD1Ln54TzKjNOYvxo=;
        b=OBhTypW9MnpR8u4FmAZPQsIRRqRqSdAq/LFI7bwllGzhCKNYiQ3C14sZqHWJVef2yv
         TDu6oQcPcnj3+nTssZo4asZBj+DEfQ6pdYbqgBYCvN0jVukAhq1pk0QHodVoEhSqhTud
         Zw30wMBKJvbf+aXxAcoOPEwhL8j2wVFpDRFi7S1SPRP0tBmZtI0oTT4hY3PfWgszjjlt
         3BIuIZDB9OQYC9WHgS14EzfWOcA+q+bOEdGIyCCqP4fNCt4W4Z2lc9Mz/YokEPuiBks4
         7f8g2ipUkQjuVYewTETQzUefjCyspYZpoXJ9jpGMM2wg0WDEA1leexv0ghhSXIggzDJp
         73cQ==
X-Forwarded-Encrypted: i=1; AL+hErFyJekm5OSC2LbkwxcxlgUo1w4CzUowQXaEBIiyKruFoem9iHHqc3c+dBfbcLbMXskNUUB2U2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsls7pJkrQ4/ocB2UiVgilfEQvBpwACausTRuXIXfycorIYwqS
	EBNnsFMm3yHJ/kKN8yXo0zyUmxL47T+F0SfzrNOnN9crGS/A0JXdsBHyFtwSHahs1Q==
X-Gm-Gg: AZFdTZdV/tc4LE1f5JPRfKK7OeEsfUYVfm+As3h2lDCjMer33Cft6QKWppyZu0MHTAJ
	V72a+ty21i/IpeHTpmkIWeHWWCiGHA7JMfZwU8zfMwIQYexpH9jD2naEKtdIEoFg6sycHqWk168
	pXVdwUn/CUSSTkqFyfbDdfp32iKvtdVTAshiutFiKNPCukXmKt1BZICtpe1aadpTiA9TdPfYsVM
	tRXhs44HVGIQaVMshea1t5xZX5VRqVLiN/ifLfGDoPrlhrpzXjlFjym7TIkEDZjDkcjDNBT+4eR
	dIhExoY/NJ5I9l9820WX8JqkCSP5e7vxGOOCTe+49+MiGSPco7ONfieuIB/rY4b3BKVY/9IPORS
	cQTVsOTeW0itwLofpkdWc5GmfqGIdDa/+Ms5Uf4YyR+m4y2sFAJW97StiH9nOhMTqcbiZ8EntPy
	f+A/OXT2zLNndjfVSCH9qkhVBUemXkuvVChnOA17rMfPc2Q0tcW8Wj1/YbxuIYLifp2itDBXNCl
	xMC/vWELoBfYUy5XSxxG9shZIZMcNSDeMNU2h4gvEtvdWXUz1iDEBaFWQEpAn/0a1fWEI40gDkR
	Il5AC/xumL4Zf+N+1fiDo4Uku/K+7KjWicmKwt3Zipy1I4PHwHpGvRalYHFZ4fw7Heo4KIC4a/y
	Nli+lkhX3C0/uI5gh3A==
X-Received: by 2002:a05:622a:5a07:b0:560:8978:21b1 with SMTP id d75a77b69052e-5608f46fcf9mr121241091cf.58.1798056886845;
        Wed, 23 Dec 2026 12:14:46 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm109421391cf.22.2026.12.23.12.14.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:14:46 -0800 (PST)
Date: Wed, 23 Dec 2026 15:14:43 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 4/6] usb: gadget: gadgetfs: NAK new setups until
 control-OUT data is read
Message-ID: <ed46c0c8-8a2d-4943-9b6b-378428a50751@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-4-a3b194680dd5@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212-gadgetfs-ep0-v11-4-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:18PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> For a delegated 3-stage control-OUT transfer, gadgetfs_setup() submits
> the data-stage request immediately and the controller acknowledges the
> transfer to the host as soon as it completes, before userspace calls
> ep0_read() to collect the payload.  If another control transfer arrives
> in the meantime, aborting the earlier state erases the completed
> transfer before userspace ever receives it, and reuses dev->req and
> dev->rbuf while ep0_read() may be copying to userspace.
> 
> When a new setup packet arrives while a properly completed control-OUT
> payload has not yet been read by userspace, or while an earlier ep0
> request is still queued, save the setup packet in dev->pending_setup and
> return without submitting an ep0 request so the controller NAKs the new
> transfer.  Once dev->req is idle and any completed control-OUT payload
> has been copied to userspace, replay dev->pending_setup and stall ep0
> with usb_ep_set_halt() if it fails while still on that request.
> 
> Clear dev->setup_out_pending when a control-OUT transfer is superseded
> or disconnected so ep0_complete() ignores stale completions, recheck
> dev->state and dev->setup_generation after queue_ep0_req() re-acquires
> dev->lock so stale GADGETFS_SETUP events are not queued, and check
> dev->setup_wLength == 0 for zero-length status acknowledgments in
> ep0_read().
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

I really can't understand the patch you posted.  It seems to do far too 
much.

Perhaps you have missed a crucial point: If a request on ep0 has been 
submitted and is still pending when the host starts a new control 
transfer by sending a SETUP packet, that request will complete with an 
error and be sent to the completion handler before the gadget driver's 
->setup() callback is invoked.  All UDC drivers _should_ behave this way 
(although I don't know if all of them actually do).

Therefore the only time when gadgetfs_setup() has to worry about a 
pending request is when the unavoidable race occurs.  That is, the 
response to an earlier control-IN transfer is received from the user and 
submitted _after_ gadgetfs_setup() is called but _before_ it can acquire 
the spinlock.  I don't know the best way to handle this race -- maybe 
try to cancel the pending request, but it may already be too late.  In 
any case, it doesn't justify the elaborate machinery added by your 
patch.

So contrary to what you wrote in the patch description and the comments, 
you don't have to do anything much for the case where a new SETUP packet 
arrives while an old ep0 request is still queued.  In general that won't 
happen, and if it does then you can't do much about it (in fact, that 
old request may be accepted by the host as the response for the new 
transfer!).

This means that about all the patch has to do is:

	Save the new setup data in dev->pending_setup when it arrives.

	When a control-IN transfer completes (or if its submission 
	fails) and when a control-OUT buffer has been read by the
	user (or the ep0 request for the OUT data fails), replay the 
	saved setup data by calling gadgetfs_setup() directly.

That should be a lot simpler than what you have done.

Alan Stern
