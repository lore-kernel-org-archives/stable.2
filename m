Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781950;
	b=k6SdvrIjyBOafmg//CBSPFOerhqAdPoA+1GVqr5KDYjKcB+UnwKJyvqzPksfI7/zDY5u
	 gCSd33zURzyPxbn11dPxVzeEdMwsYwvtzBZqKJm/X/aehbTFg+n3NYcPtWMNxK41fY5ZH
	 B4yNG1fwyOb1vYmd26CQiwoNo8f6tot9p+6OOG5JUgT3upZdBv57hEIZku6HAksx8BS8+
	 kpUFbfeZiDQaCXakMu8uPJsccg7BJkLswdIFtUxLYdRNOKF6kcq3WT/Jk2eP9ur9BDs1w
	 u43UphUv5/Gb3PHxGrzvJRXOfKJ0nKCGyiMEYihtnWsDVsOhic6WHCfwJ9BswwJQ4DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781950;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gsnCpAk4yUgIY+0QhUkAtBaRQpSXWTkjJX8hANbXmQs=;
	b=FHV435OzRoQmumoozWrTI4bZsW3TLBWXOXsVtoI8e2e+QB7UPnzSDiWT/8jYG/i0GxF7
	 D7cjRgDi5QSldMr5xJXe4CTVWktC1H7MHi0XS/sg9H1ksA3GNz+8jDrwJbmeOWRAhL3QY
	 /1negN3x+EkhVlObo9OZP4vAL1jWdrVbaP4XY0UIsE9ez4SJmMypQd+96K8ybUJ/0BDXq
	 1T63mFfhu1f6f76n/U8qXZL/PGJ/oGhBxAbcRo7EG3IEGOD8tG5hk+yCKO1X1O5WYZ0+H
	 yWxf9ROLLbHYCuimj0jbsdTiK/um8iET82Hxqz4fxIvuqJWWYpd1X//kApY0iQO7j4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e2X+toET;
	arc=none smtp.remote-ip=91.218.175.59
Received: from mta0.migadu.com (out-59.mta0.migadu.com [91.218.175.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8418606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8418606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e2X+toET
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=h/C7O1nRmDLXCb7cJkrUnGSht0aFFgYFdr10ufmN7P8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796781948; v=1; x=1797386748;
 b=e2X+toETa+jnEbCx2dMifsdXCwmUP0icwgc2AhG1xOpPd3rtUGxh9mVN0zS6NMymQrNKMdlO
 bcYb0pziqHCm83thZDY2yvHmT1TSXw1pFbFYXSywDX1QvPVRwSVjO0U69imVGTJTpwDEdd83tF1
 imHxqbouZAdVnVMy5docj6EA=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6d37262c78c28253;
	Wed, 09 Dec 2026 02:05:47 +0000
X-Mizu-Trace-ID: 6d37262c78c28253
X-Migadu-Flow: FLOW_OUT
Message-ID: <12c516ca-d2a3-4ad5-9f55-addd7b5de5cd@linux.dev>
Date: Wed, 9 Dec 2026 11:05:36 +0900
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
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
To: Petr Mladek <pmladek@suse.com>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
 Steven Rostedt <rostedt@goodmis.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, linux-kernel@vger.kernel.org,
 Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
 <axhNCyVB6UzOxJe9@pathway.suse.cz>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <axhNCyVB6UzOxJe9@pathway.suse.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026/12/9 at 3:31 Petr Mladek wrote:
> On Fri 2026-11-27 16:15:48, Xuanqiang Luo wrote:
>> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>>
>> When console logging is temporarily disabled via syslog(2)
>> SYSLOG_ACTION_CONSOLE_OFF (e.g., "dmesg -D" or Plymouth during boot),
>> do_syslog() stores console_loglevel in saved_console_loglevel and later
>> restores it on SYSLOG_ACTION_CONSOLE_ON (e.g., "dmesg -E" or
>> plymouth-quit).
>>
>> Commit 1aaad49e856c ("printk: Restore previous console_loglevel when
>> re-enabling logging") clears saved_console_loglevel on
>> SYSLOG_ACTION_CONSOLE_LEVEL ("dmesg -n") so an explicit loglevel update
>> implicitly re-enables console logging. However, /proc/sys/kernel/printk
>> uses proc_dointvec() directly and leaves saved_console_loglevel stale.
>> If systemd-sysctl sets kernel.printk (e.g., "4 4 1 7") while console
>> logging is disabled during boot, a later SYSLOG_ACTION_CONSOLE_ON
>> silently overwrites console_loglevel back to the old saved value (e.g.,
>> 7), flooding slow serial consoles with notice/info messages.
>>
>> Move saved_console_loglevel to file scope and wrap proc_dointvec() in
>> printk_sysctl_set_loglvl() to reset saved_console_loglevel to
>> LOGLEVEL_DEFAULT on successful writes
> 
> This is good.
> 
>> , while leaving it intact on reads,
>> empty/invalid writes, and non-zero-offset writes ignored under
>> SYSCTL_WRITES_STRICT. Because /proc/sys/kernel/printk always writes
>> starting at console_loglevel, valid offset-0 writes clear
>> saved_console_loglevel even when re-writing the current loglevel (e.g.,
>> kernel.printk = "1 4 1 7"), matching SYSLOG_ACTION_CONSOLE_LEVEL
>> semantics (at the cost of also clearing it if a caller rewrites
>> console_loglevel solely to adjust later fields).
> 
> This is a lot of words which are hard to follow. It might be enough to
> say that the saved value is cleared only when a new one is set.

Hi Petr, thanks a lot for taking such a close look and for all the
suggestions.

Yeah, I definitely got too wordy there. I will trim the changelog in v2.

>> Serialize saved_console_loglevel and console_printk[] updates across
>> do_syslog() and /proc/sys/kernel/printk with a dedicated
>> console_loglevel_lock mutex
> 
> Using mutex for synchronizing few assigments look like an overkill.
> Sleeping locks are typically used to synchronize non-trivial
> operations.
> 
> Simple spink_lock would be better.

Actually, I felt a mutex was a bit heavy too. The reason I didn't use a
spinlock directly is that when I checked kernel/sysctl.c,
proc_dointvec() calls kmemdup(..., GFP_KERNEL) when
table->maxlen > sizeof(int), so it can sleep. If we end up keeping a
lock, I can move the parsing outside the spinlock. Though if we go with
your force_minimum_loglevel idea below, I guess we won't need a lock at
all.

>> (using READ_ONCE/WRITE_ONCE for console_loglevel to match proc_dointvec())
> 
> This does not explain why READ_ONCE/WRITE_ONCE is there. On the 1st
> look, using READ_ONCE/WRITE_ONCE in a code synchronized by mutex
> does not make much sense.
> 
> On the 2nd look, the READ_ONCE/WRITE_ONCE actualy make sense
> because console_loglevel is read without taking any
> locks in several other code paths, especially in
> suppress_message_printing(). So, this is the reason and this is
> also why proc_dointvec() uses the READ_ONCE/WRITE_ONCE.

Right, I didn't explain the reason well there. As you suggested below,
for v2 I will split the READ_ONCE()/WRITE_ONCE() changes into a
separate patch and explain that they pair with lockless readers like
suppress_message_printing().

>> , keeping syslog_lock scoped
>> to ringbuffer reader state and avoiding contention or lock-ordering
>> dependencies with syslog readers and console registration.
> 
>> --- a/kernel/printk/printk.c
>> +++ b/kernel/printk/printk.c
>> @@ -1737,11 +1737,17 @@ static void syslog_clear(void)
>>   	mutex_unlock(&syslog_lock);
>>   }
>>   
>> +/*
>> + * Protects @saved_console_loglevel and serializes syslog(2) and
>> + * /proc/sys/kernel/printk updates to console_printk[].
>> + */
>> +static DEFINE_MUTEX(console_loglevel_lock);
>> +static int saved_console_loglevel = LOGLEVEL_DEFAULT;
>> +
>>   int do_syslog(int type, char __user *buf, int len, int source)
>>   {
>>   	struct printk_info info;
>>   	bool clear = false;
>> -	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
>>   	int error;
>>   
>>   	error = check_syslog_permissions(type, source);
>> @@ -1782,26 +1788,32 @@ int do_syslog(int type, char __user *buf, int len, int source)
>>   		break;
>>   	/* Disable logging to console */
>>   	case SYSLOG_ACTION_CONSOLE_OFF:
>> +		mutex_lock(&console_loglevel_lock);
>>   		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
>> -			saved_console_loglevel = console_loglevel;
>> -		console_loglevel = minimum_console_loglevel;
>> +			saved_console_loglevel = READ_ONCE(console_loglevel);
>> +		WRITE_ONCE(console_loglevel, minimum_console_loglevel);
>> +		mutex_unlock(&console_loglevel_lock);
> 
> Sigh, this is rather complicated. An easier solution might be to
> introduce a variable similar to "ignore_loglevel", e.g.
> 
> static bool __read_mostly force_minimum_loglevel;
> 
> Then this code can be as simple as:
> 
> 	case SYSLOG_ACTION_CONSOLE_OFF:
> 		force_minimum_loglevel = true;
> 		break;

Yeah, this is much cleaner, since we can drop both
saved_console_loglevel and the lock.

I went through the console_loglevel users in the tree with this
approach in mind, and ran into a few things I'm not completely sure
about:

First is console_verbose() (called on panic, oops, watchdog, etc.).
Right now, if the system crashes while dmesg -D is active (for instance
during boot under Plymouth), console_verbose() bumps console_loglevel
so the backtrace still makes it to the console. With
force_minimum_loglevel, I think console_verbose() would also need to
clear force_minimum_loglevel (when !printk_console_no_auto_verbose),
otherwise non-KERN_EMERG messages during a panic/oops would still be
suppressed.

Then there are paths that write console_loglevel directly, like
sysrq_handle_loglevel() (Alt-SysRq-0..9), sysrq_handle_{term,kill}(),
and kdb. While force_minimum_loglevel is true, changing the loglevel
via SysRq wouldn't actually take effect unless those paths clear it as
well.

One more thing I noticed is a user-visible difference on reads: today,
after dmesg -D, reading /proc/sys/kernel/printk shows
minimum_console_loglevel as the first value (which also matches
man 2 syslog). If we leave console_loglevel untouched, reads will keep
showing the original value unless we also override the first field on
reads in printk_sysctl_set_loglvl().

I'm honestly a bit unsure which way is better. Would you rather go with
force_minimum_loglevel and handle those cases too, or stick with
saved_console_loglevel and a spinlock?

>>   		break;
>>   	/* Enable logging to console */
>>   	case SYSLOG_ACTION_CONSOLE_ON:
>> +		mutex_lock(&console_loglevel_lock);
>>   		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
>> -			console_loglevel = saved_console_loglevel;
>> +			WRITE_ONCE(console_loglevel, saved_console_loglevel);
>>   			saved_console_loglevel = LOGLEVEL_DEFAULT;
>>   		}
>> +		mutex_unlock(&console_loglevel_lock);
>>   		break;
> 
> This could be:
> 
> 	case SYSLOG_ACTION_CONSOLE_ON:
> 		force_minimum_loglevel = false;
> 		break;
> 
> 
>>   	/* Set level of messages printed to console */
>>   	case SYSLOG_ACTION_CONSOLE_LEVEL:
>>   		if (len < 1 || len > 8)
>>   			return -EINVAL;
>> +		mutex_lock(&console_loglevel_lock);
>>   		if (len < minimum_console_loglevel)
>>   			len = minimum_console_loglevel;
>> -		console_loglevel = len;
>> +		WRITE_ONCE(console_loglevel, len);
> 
> The WRITE_ONCE is good. But it is should be added in a separate patch.
> 
>>   		/* Implicitly re-enable logging to console */
>>   		saved_console_loglevel = LOGLEVEL_DEFAULT;
> 
> The variable saved_console_loglevel won't be needed anymore.
> 
>> +		mutex_unlock(&console_loglevel_lock);
>>   		break;
>>   	/* Number of chars in the log buffer */
>>   	case SYSLOG_ACTION_SIZE_UNREAD:
> 
> Then we could update
> 
> static bool suppress_message_printing(int level)
> {
> 	int check_console_loglevel;
> 
> 	/* ignore_loglevel has historically the highest priority */
> 	if ((unlikely)ignore_loglevel)
> 		return false;
> 
> 	if ((unlikely)force_minimum_loglevel)
> 		check_console_loglevel = minimum_console_loglevel;
> 	else
> 		check_console_loglevel = READ_ONCE(console_loglevel);
> 
> 	return level >= use_console_loglevel;
> }
> 
>> @@ -1855,6 +1867,34 @@ SYSCALL_DEFINE3(syslog, int, type, char __user *, buf, int, len)
>>   	return do_syslog(type, buf, len, SYSLOG_FROM_READER);
>>   }
>>   
>> +#ifdef CONFIG_SYSCTL
>> +int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
>> +			     void *buffer, size_t *lenp, loff_t *ppos)
>> +{
>> +	loff_t pos = *ppos;
>> +	int old_loglevel;
>> +	int err;
>> +
>> +	if (!write)
>> +		return proc_dointvec(table, write, buffer, lenp, ppos);
>> +
>> +	mutex_lock(&console_loglevel_lock);
>> +	old_loglevel = READ_ONCE(console_loglevel);
>> +	err = proc_dointvec(table, write, buffer, lenp, ppos);
>> +	/*
>> +	 * Implicitly re-enable logging to console. Under SYSCTL_WRITES_STRICT,
>> +	 * non-zero-offset writes return 0 without updating table->data, so
>> +	 * require either offset 0 or an observed console_loglevel change.
>> +	 */
>> +	if (!err && *lenp &&
>> +	    (!pos || READ_ONCE(console_loglevel) != old_loglevel))
> 
> Why "!pos"? IMHO, the handler is allowed to skip spaces when
> SYSCTL_WRITES_LEGACY is used. I think that ("!err" && "*lenp") check
> should be enough to make sure that some values were updated.
> 
> Also I would skip the comparison of old_loglevel value.
> I would assume that a successful write disables the forced minimum_loglevel.
> 
>> +		saved_console_loglevel = LOGLEVEL_DEFAULT;
>> +	mutex_unlock(&console_loglevel_lock);
> 
> We will still need this helper function. But I would just do something like:
> 
> 	err = proc_dointvec(table, write, buffer, lenp, ppos);
> 
> 	/*
> 	 * Successful write implicitly re-enables logging to the console.
> 	 * Under SYSCTL_WRITES_STRICT, non-zero-offset writes return 0
> 	 * without updating table->data, so require some read lenght.
> 	 */
> 	if (!err && *lenp)
> 		force_minimum_loglevel = false;

Oh, about !pos: when I looked at proc_vec() in kernel/sysctl.c, under
the default SYSCTL_WRITES_STRICT it does:

     if (SYSCTL_USER_TO_KERN(dir)) {
         if (proc_first_pos_non_zero_ignore(ppos, table))
             goto out;
     }
     ...
out:
     *ppos += *lenp;

     return err;

So when a non-zero-offset write gets ignored, it jumps straight to out
and returns 0 with *lenp still non-zero (not cleared to 0), without
touching table->data at all. That's why I added the !pos check in v1,
and the old_loglevel check was just a fallback for
SYSCTL_WRITES_LEGACY/WARN.

Honestly though, non-zero-offset writes are pretty obscure. If you
think it's not worth worrying about that edge case, just checking
(write && !err && *lenp) (so reads don't clear it) is totally fine with
me, and the code is definitely much cleaner.

Thanks again,
Xuanqiang
