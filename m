Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.154.21.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107613;
	b=gpGXrM2s0lUzyYo1+Wtjxpw5wMIa7BRgCqUOOrycGjzNiwH3FSOlxqwoL4bUnU3JB5cW
	 51XxN4QRYvRcGamTz8mI7es6Y9A5J0kRC1WeWu/Afmk0x/0gBCUHEaWa+vyE6L/GZLIBD
	 efKpvU09UpaB7zKLwaUaJcgK29DkNDHVcNQAYV8bSV+ZqFFWyeLi+8+6C1YG81o9L3buy
	 /H9el1/UT/7oUsaK7fvnWSjrCd0BzmTMYP8erOPrVff8qxQdeWIZOfub285DbiJPisTxL
	 s3Q/DQORJLYWBr+hEZ0zjzRvF0MvFcGhWqrUnPYmFL2S3hax7VTZ9znHnQO9nL+sYmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107613;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-KSE-ServerInfo:X-KSE-AntiSpam-Interceptor-Info:
	 X-KSE-AntiSpam-Version:X-KSE-AntiSpam-Status:X-KSE-AntiSpam-Method:
	 X-KSE-AntiSpam-Rate:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:X-KSE-AntiSpam-Info:
	 X-KSE-Antiphishing-Info:X-KSE-Antiphishing-ScanningType:
	 X-KSE-Antiphishing-Method:X-KSE-Antiphishing-Bases:
	 X-KSE-Antivirus-Interceptor-Info:X-KSE-Antivirus-Info:
	 X-KSE-Attachment-Filter-Triggered-Rules:
	 X-KSE-Attachment-Filter-Triggered-Filters:
	 X-KSE-BulkMessagesFiltering-Scan-Result;
	bh=Wdw1CoSMMAim2fI1u89X124HK5v2ta/bj6JhRsSc6oM=;
	b=4SwtwhpqtWV5fsu8NZgAzQgslhiZ/bZQGUWc/C3aSIOW0D/0UMVbhZPebq60mcem1MBm
	 KgWKFqlf/9Mh7cVF2mohR+StuMWqhCdJIHmuyfsrXYUQzIcJsgy5qkrbmOIXb9o+w5vpe
	 tsQEqLJ5FOTJT13sXQ9sLpTXVJeZ+7nQVZXFy2sF0FO7OyaKnLsMzQrQE7tBdZo9PMV5B
	 wtltJv5hC6BE02R/VX/MyERkPuqzC5TwRzVzXy6hzmFAyltJmaMirpWZi/aQHcJ9aEoG9
	 tt9AldemPMaaryZDLMWlj0CMP6n8tkZbqmVNroxEgrrXW7rfRPOXnfpJiWWlUVkU9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=omp.ru;
	spf=(null) smtp.mailfrom=omp.ru;
	arc=none smtp.remote-ip=90.154.21.10
Received: from mx01.omp.ru (mx01.omp.ru [90.154.21.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4217606A31A;
	Sat, 12 Dec 2026 20:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4217606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omp.ru
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=omp.ru
Received: from [192.168.2.104] (91.79.12.137) by msexch01.omp.ru (10.188.4.12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.2.1258.12; Sat, 12 Dec
 2026 23:30:48 +0300
Message-ID: <2178c5b8-fd81-4207-a3f3-592af12f0b85@omp.ru>
Date: Sat, 12 Dec 2026 23:30:16 +0300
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
Subject: Re: [PATCH net] net: ravb: request the IRQ after driver state is
 ready
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, =?UTF-8?Q?Niklas_S=C3=B6derlund?=
	<niklas.soderlund@ragnatech.se>, <netdev@vger.kernel.org>,
	<linux-renesas-soc@vger.kernel.org>
CC: Paul Barker <paul@pbarker.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Claudiu
 Beznea <claudiu.beznea.uj@bp.renesas.com>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: en-US
From: Sergey Shtylyov <s.shtylyov@omp.ru>
Organization: Open Mobile Platform
In-Reply-To: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: msexch01.omp.ru (10.188.4.12) To msexch01.omp.ru
 (10.188.4.12)
X-KSE-ServerInfo: msexch01.omp.ru, 9
X-KSE-AntiSpam-Interceptor-Info: scan successful
X-KSE-AntiSpam-Version: 6.1.1, Database issued on: 12/12/2026 20:22:17
X-KSE-AntiSpam-Status: KAS_STATUS_NOT_DETECTED
X-KSE-AntiSpam-Method: none
X-KSE-AntiSpam-Rate: 19
X-KSE-AntiSpam-Info: Lua profiles 208376 [Dec 12 2026]
X-KSE-AntiSpam-Info: Version: 6.1.1.29
X-KSE-AntiSpam-Info: Envelope from: s.shtylyov@omp.ru
X-KSE-AntiSpam-Info: LuaCore: 138 0.3.138
 1cb7477389d6c54661f6462440612b22bd165dc4
X-KSE-AntiSpam-Info: {rep_avail}
X-KSE-AntiSpam-Info: {Tracking_from_domain_doesnt_match_to}
X-KSE-AntiSpam-Info: {SMTP from is not routable}
X-KSE-AntiSpam-Info: {Found in DNSBL: 91.79.12.137 in (user) dbl.spamhaus.org}
X-KSE-AntiSpam-Info:
	91.79.12.137:7.1.3,7.1.4;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2;omp.ru:7.1.1
X-KSE-AntiSpam-Info: {Tracking_ip_hunter}
X-KSE-AntiSpam-Info: {Tracking_test_not_seen_ips}
X-KSE-AntiSpam-Info: {Tracking_test_seen_ips_negative}
X-KSE-AntiSpam-Info: {Tracking_test_seen_urls_domains_negative}
X-KSE-AntiSpam-Info: FromAlignment: s
X-KSE-AntiSpam-Info: ApMailHostAddress: 91.79.12.137
X-KSE-AntiSpam-Info: {DNS response errors}
X-KSE-AntiSpam-Info: Rate: 19
X-KSE-AntiSpam-Info: Status: not_detected
X-KSE-AntiSpam-Info: Method: none
X-KSE-AntiSpam-Info: Auth:dmarc=temperror header.from=omp.ru;spf=temperror
 smtp.mailfrom=omp.ru;dkim=none
X-KSE-Antiphishing-Info: Clean
X-KSE-Antiphishing-ScanningType: Heuristic
X-KSE-Antiphishing-Method: None
X-KSE-Antiphishing-Bases: 12/12/2026 20:24:00
X-KSE-Antivirus-Interceptor-Info: scan successful
X-KSE-Antivirus-Info: Clean, bases: 12/12/2026 7:00:00 PM
X-KSE-Attachment-Filter-Triggered-Rules: Clean
X-KSE-Attachment-Filter-Triggered-Filters: Clean
X-KSE-BulkMessagesFiltering-Scan-Result: InTheLimit

On 12/11/26 10:20 PM, Yuanfu Xie wrote:

> ravb_probe() calls ravb_setup_irqs() at
> drivers/net/ethernet/renesas/ravb_main.c:3060.  That registers
> ravb_interrupt() with IRQF_SHARED (:2940, :2948).  priv->addr is
> assigned at :3091, priv->lock is initialized at :3100 and
> priv->ts_skb_list at :3143, so an interrupt on the shared line can run
> the handler before any of them is ready.  The natural window is only
> the short interval between the IRQ request and those initializations;
> the test widened that interval deliberately to make it deterministic.
   Oops, looks like I missed it while reviewing Clauidiu's patch... :-/

> The handler's early-out is !pm_runtime_active() (:1270).  A device
> starts with disable_depth == 1 (drivers/base/power/runtime.c:1864) and
> pm_runtime_active() is true while disable_depth is non-zero
> (include/linux/pm_runtime.h:170-171), so the guard lets the handler
> through.  The handler then takes the zeroed priv->lock (:1273) and reads
> ISS through ravb_read() -> ioread32(priv->addr + ISS) with priv->addr
> still NULL (ravb.h:1175).  In the test kernel below, which uses the
> generic iomap path, that read warns and returns 0xffffffff; the

   Hm, I thought a read from non-powered/clocked device usually returns 0
on ARM...

> all-ones status then reaches ravb_timestamp_interrupt() (:1247) and
> ravb_get_tx_tstamp() (:721), which walks the never initialized
> priv->ts_skb_list (:741) and dereferences NULL:

   Hm, your patch description looks excessively detailed -- no need to give
the line #s (which will change in the future anyway). Did you employ AI for
writing the description? :-)

>   BUG: KASAN: null-ptr-deref in ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>   Read of size 8 at addr 0000000000000000 by task repro/82
>   Call Trace:
>    <IRQ>
>    ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>    ravb_interrupt+0x13b/0x1e0 [ravb]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_simple_irq+0xdf/0x100
>    </IRQ>
>   BUG: kernel NULL pointer dereference, address: 0000000000000000
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>   CR2: 0000000000000000
> 
> On R-Car hardware ioread32() is a direct read of priv->addr + ISS, so
> the same path faults at that read.
> 
> Found by a static analysis of probe() ordering in this driver.  The
> test used loadable modules and did not modify the driver or the rest of
> the kernel.
> 
> Move ravb_setup_irqs() after netif_napi_add() and before
> register_netdev(), so priv->addr, priv->lock, priv->ts_skb_list and both
> NAPI instances are ready before the handler can run.  A failure now
> goes to out_napi_del, which undoes the NAPI registrations, the MDIO bus
> and the coherent descriptor memory exactly like the existing
> register_netdev() failure path.  INIT_LIST_HEAD(&priv->ts_skb_list)
> moves next to spin_lock_init() so the list is initialized with the
> lock.

   This last change doesn't seem necessary in this fix IIUC, it should
better be done as a follow-up patch (against net-next.git)...
> Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
[...]
MBR, Sergey

