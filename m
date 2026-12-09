Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822016;
	b=d/V+jbQCzvDshGLrgR77iKR+k4kenEfgBPCgn1FS2DZ1dsLKUh3s2pkhkKyJxtcYBaUc
	 9D6hPWcZowwYIKyFJopxsQq5vUEF4x1d53ay0z9PQWLyM5xEDM+dv9MMc7JCARNT3rM3j
	 c/4WuUm+oW5MIpVaT+PRmurPWXa7CBtUIpotkbWvpD/zBsbjbXdn3lqomRifhHNlGM/qJ
	 uXYOKUWBvAIeUIWpvKGBqiyVGk+Cat7rkgQQy+s7+WoTmosC8GCcF0mbMWiScyDqeuPrH
	 CwwwBlJvRLTjUa4HkQn3tq3f3Xvl0KSmwlvZyv2qbkQOaOc5w2NC9MDJqvZN2KUlYXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822016;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qn1SLgaLQoCNUx0S7eIFPn7/stgyys/UU+uEKqfVnZY=;
	b=k9C7Gn8OaMFhtmnCiNLaLvgYxfaOPIbGzAY/fl0kdZbpz/FCcEXVq4JC0XeLD54o37q4
	 /VjvEjFYpl3TloscZfQcpqWV6ldP/43h02/E6IAfYKQIrP8HnTwsWU1I0pAcHHorX8ceb
	 r1BCjcWVy2wK902QxXrGOQUTS6clT+K9iW+ZUpPJ9dGOxw7IYNxhXbkrBbMeSHVSdnS6R
	 cBoU8DyIXcq+khZWjoaZhdyipZrrjvANaXN17rMkoVhmRQ00iMorXpECwvwb3UJyZSQ/I
	 cPgldIoUyZdoP822loNX1rf4mrRS16XlXf8Z/ngraaPGgogojBMUOpylVGoLiq3UMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="NK3e/1lW";
	arc=none smtp.remote-ip=91.218.175.157
Received: from mta0.migadu.com (out-157.mta0.migadu.com [91.218.175.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4EB606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NK3e/1lW
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DY7pPSWg8DMRXVMqeH+TijeD6Ul2QNHd/FzyNRaMhn4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796822013; v=1; x=1797426813;
 b=NK3e/1lWU5lHMJVqCZ9wWv5JTtgEPUJi1TxPL8yBQSauznv64iv7Ivr0O1Xh8qziR3qipel5
 glYXS7w8qLD08uTaGzYqGQocj8CyWx2Nr76VhXtG0nZmPBqQE8SiRQYZ7Ll3MUzF7DpkkgY73mv
 2IiqbV6jaY2uBGEveUx3XI0s=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f96c20b9da1916b2;
	Wed, 09 Dec 2026 13:13:33 +0000
X-Mizu-Trace-ID: f96c20b9da1916b2
X-Migadu-Flow: FLOW_OUT
Message-ID: <1933175c-dfe7-4bab-a867-4fb864842fca@linux.dev>
Date: Wed, 9 Dec 2026 22:13:23 +0900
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
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
To: Petr Mladek <pmladek@suse.com>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
 Steven Rostedt <rostedt@goodmis.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, linux-kernel@vger.kernel.org,
 Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
 <axhNCyVB6UzOxJe9@pathway.suse.cz>
 <12c516ca-d2a3-4ad5-9f55-addd7b5de5cd@linux.dev> <axlJaOx63VQDAkeM@pathway>
In-Reply-To: <axlJaOx63VQDAkeM@pathway>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Right, these paths would need to clear force_minimum_loglevel as well.
> 
> In fact, these paths were buggy even before because they did not
> reset saved_console_loglevel. They suffered by the same bug
> which we try to fix by this patch.
> 
>> One more thing I noticed is a user-visible difference on reads: today,
>> after dmesg -D, reading /proc/sys/kernel/printk shows
>> minimum_console_loglevel as the first value (which also matches
>> man 2 syslog). If we leave console_loglevel untouched, reads will keep
>> showing the original value unless we also override the first field on
>> reads in printk_sysctl_set_loglvl().
>>
>> I'm honestly a bit unsure which way is better. Would you rather go with
>> force_minimum_loglevel and handle those cases too, or stick with
>> saved_console_loglevel and a spinlock?
> 
> I think about introducing a helper function:
> 
> /**
>   * set_console_loglevel_force - update console_loglevel and prevent
>   *	other limitations
>   * @level: new console_loglevel value
>   *
>   * Use this function when the user clearly wants to set another
>   * console_loglevel and remove existing limitations, e.g.
>   * a temporary minimal loglevel.
>   *
>   * Note that ignore_loglevel always have a precedence.
>   */
> void set_console_loglevel_force(int level)
> {
> 	console_logevel = level;
> 	force_minimum_loglevel = false;
> }
> 
> We could use it in the sysctl, sysrq, and console_verbose() interface.

Yeah, introducing set_console_loglevel_force() sounds good to me. And
you're right, fixing those paths together is much cleaner.

Just to make sure I have this right: in printk_sysctl_set_loglvl(),
since proc_dointvec() already updates console_printk[] directly, I can
just clear force_minimum_loglevel = false on a successful write, and
call set_console_loglevel_force() from SYSLOG_ACTION_CONSOLE_LEVEL,
sysrq, and console_verbose().

> In addition, console_loglevel is updated in:
> 
>    + kdb_show_stack(), kdb_dumpregs(): I would replace the
> 	console_loglevel manipulation with
> 	printk_force_console_enter()/exit(), like we already
> 	do in __handle_sysrq(). I think that it actually better
> 	handles the purpose.

I checked kdb_bt.c, kdb_main.c, and kdb_io.c, and replacing that with
printk_force_console_enter() might break kdb logging. Both functions
run with kdb_trap_printk++, so printk() already gets diverted in
vprintk() into vkdb_printf() and printed via kdb_msg_write(). When kdb
logging is enabled, vkdb_printf() intentionally sets console_loglevel
to CONSOLE_LOGLEVEL_SILENT before calling printk() so it only records
to the log buffer without printing to consoles again. If
printk_force_console_enter() is active around it, vprintk_store() tags
the record with LOG_FORCE_CON and bypasses CONSOLE_LOGLEVEL_SILENT. So
I'm inclined to leave those two kdb paths as is.

>    + debug_kernel(), quiet_kernel(), loglevel(): I would keep it
> 	as is because they just set some default during early boot.
> 
>    + vkdb_printf: I would keep it as is as well. The code just wants
> 	to silent the console which is similar to
> 	force_minimul_loglevel.
> 
>    + uv_nmi_dump_state(): Here we might need to clear/restore
> 	force_minimul_loglevel. But honestly, I believe that
> 	the console_loglevel manipulation does not have any
> 	effect here because this code is called in NMI context
> 	and the console handling is always deferred there,
> 	see is_printk_legacy_deferred().
> 
> How does this sound, please?

Also, about reading /proc/sys/kernel/printk while dmesg -D
(force_minimum_loglevel) is active: I'm leaning toward overriding the
first field to minimum_console_loglevel on reads in
printk_sysctl_set_loglvl() (passing a local copy to proc_dointvec()
when force_minimum_loglevel is true). It's simple, keeps the existing
userspace and man 2 syslog behavior, and avoids showing the old level
when console logging is actually muted.

If those two points sound reasonable to you, I'll prepare v2 once the
proc_dointvec() discussion with Joel settles.

Thanks,
Xuanqiang
