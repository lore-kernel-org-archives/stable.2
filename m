Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.154.21.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450022;
	b=CMsreJYBXE7NZ7ae3HIpjCzwBJ6M8kpKFEvX9kJjcLxITqK/6Nzto/TMwQk6PeCPg//J
	 vm2zZgQ3caN776CSPSXOoJoeIvLxLyJMe6efKairo2V8Hul25eK/M5wDZCMUYAc906zFw
	 CgkHitcqPlJuTcQCY2RgAxoc3TeT5qXnToe3Rwol6fgCSGCaklEDq3XMnZNUPytKHVCYp
	 tCPwE01vT/O5YVBLfSMqpiD/TuNK9WycpuTij4AZy+uTdrqoDQG7l/lgO2yvlSbKY9/51
	 bYaT+FQiS79pozU1zyi1hUeWi+m9sdgucAM+GrMiEd8BehniQnH/LFvrfO2p7LjMJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450022;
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
	 X-KSE-AntiSpam-Info:X-KSE-Antiphishing-Info:
	 X-KSE-Antiphishing-ScanningType:X-KSE-Antiphishing-Method:
	 X-KSE-Antiphishing-Bases:X-KSE-Antivirus-Interceptor-Info:
	 X-KSE-Antivirus-Info:X-KSE-Attachment-Filter-Triggered-Rules:
	 X-KSE-Attachment-Filter-Triggered-Filters:
	 X-KSE-BulkMessagesFiltering-Scan-Result;
	bh=+E7XhDz1EzUK+VtObgbH9n00vpEB7RHDeJESUPJ/slY=;
	b=FF4sSHFLX/zhLVMvgf6WLZxT5bijrSNFL0Wq/JGZgzwAazcVL8W67Q8y07sbtTAR6PlF
	 8HLvfYls/f1eAS7IAXS8IdUb1scRJVxspjp8+Uw+NzpEEjMn6ngQ2IltB8C/zKLvDOfSp
	 u+kQal1xGq1NaP0aG7tJoMF28sur5iyBcHERVWQvAuKBmHSW0fGQiPKfkZLeFkyYuoMBB
	 zTncIeVcK65NP1FIlWmIzjU4v3LYyiFa+vG5Fx3nvy1nDiPUpV9lmVAvWirWZ9IFWqCVX
	 VUXBi1w5qzqE0caVdnKv7W+3914E47dnrVU9j2NKZEZam6MbHjnnU5RfEgjGl16z4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=omp.ru;
	spf=pass smtp.mailfrom=omp.ru;
	arc=none smtp.remote-ip=90.154.21.10
Received: from mx01.omp.ru (mx01.omp.ru [90.154.21.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19940606A320;
	Wed, 16 Dec 2026 19:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19940606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omp.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omp.ru
Received: from [192.168.2.104] (91.79.33.249) by msexch01.omp.ru (10.188.4.12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.2.1258.12; Wed, 16 Dec
 2026 22:40:00 +0300
Message-ID: <d7d2a2d8-b930-4cf5-9972-1f0515d3d08d@omp.ru>
Date: Wed, 16 Dec 2026 22:39:59 +0300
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
Subject: Re: [PATCH net v3] net: ravb: request the IRQ after driver state is
 ready
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, =?UTF-8?Q?Niklas_S=C3=B6derlund?=
	<niklas.soderlund@ragnatech.se>, <netdev@vger.kernel.org>,
	<linux-renesas-soc@vger.kernel.org>
CC: Paul Barker <paul@pbarker.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Claudiu
 Beznea <claudiu.beznea.uj@bp.renesas.com>, Jacob Keller
	<jacob.e.keller@intel.com>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>
Content-Language: en-US
From: Sergey Shtylyov <s.shtylyov@omp.ru>
Organization: Open Mobile Platform
In-Reply-To: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: msexch01.omp.ru (10.188.4.12) To msexch01.omp.ru
 (10.188.4.12)
X-KSE-ServerInfo: msexch01.omp.ru, 9
X-KSE-AntiSpam-Interceptor-Info: scan successful
X-KSE-AntiSpam-Version: 6.1.1, Database issued on: 12/16/2026 19:24:43
X-KSE-AntiSpam-Status: KAS_STATUS_NOT_DETECTED
X-KSE-AntiSpam-Method: none
X-KSE-AntiSpam-Rate: 19
X-KSE-AntiSpam-Info: Lua profiles 208499 [Dec 16 2026]
X-KSE-AntiSpam-Info: Version: 6.1.1.29
X-KSE-AntiSpam-Info: Envelope from: s.shtylyov@omp.ru
X-KSE-AntiSpam-Info: LuaCore: 138 0.3.138
 1cb7477389d6c54661f6462440612b22bd165dc4
X-KSE-AntiSpam-Info: {rep_avail}
X-KSE-AntiSpam-Info: {Tracking_from_domain_doesnt_match_to}
X-KSE-AntiSpam-Info: {SMTP from is not routable}
X-KSE-AntiSpam-Info: {Found in DNSBL: 91.79.33.249 in (user)
 b.barracudacentral.org}
X-KSE-AntiSpam-Info: {Found in DNSBL: 91.79.33.249 in (user) dbl.spamhaus.org}
X-KSE-AntiSpam-Info:
	omp.ru:7.1.1;91.79.33.249:7.1.3,7.1.4;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2
X-KSE-AntiSpam-Info: {Tracking_ip_hunter}
X-KSE-AntiSpam-Info: {Tracking_test_not_seen_ips}
X-KSE-AntiSpam-Info: {Tracking_test_seen_ips_negative}
X-KSE-AntiSpam-Info: {Tracking_test_seen_urls_domains_negative}
X-KSE-AntiSpam-Info: FromAlignment: s
X-KSE-AntiSpam-Info: ApMailHostAddress: 91.79.33.249
X-KSE-AntiSpam-Info: {DNS response errors}
X-KSE-AntiSpam-Info: Rate: 19
X-KSE-AntiSpam-Info: Status: not_detected
X-KSE-AntiSpam-Info: Method: none
X-KSE-AntiSpam-Info: Auth:dmarc=temperror header.from=omp.ru;spf=temperror
 smtp.mailfrom=omp.ru;dkim=none
X-KSE-Antiphishing-Info: Clean
X-KSE-Antiphishing-ScanningType: Heuristic
X-KSE-Antiphishing-Method: None
X-KSE-Antiphishing-Bases: 12/16/2026 19:26:00
X-KSE-Antivirus-Interceptor-Info: scan successful
X-KSE-Antivirus-Info: Clean, bases: 12/16/2026 5:22:00 PM
X-KSE-Attachment-Filter-Triggered-Rules: Clean
X-KSE-Attachment-Filter-Triggered-Filters: Clean
X-KSE-BulkMessagesFiltering-Scan-Result: InTheLimit

On 12/14/26 10:33 AM, Yuanfu Xie wrote:

> ravb_setup_irqs() registers ravb_interrupt() with IRQF_SHARED before
> priv->addr, priv->lock and priv->ts_skb_list are initialized.  An
> interrupt on the shared line can therefore run the handler with NULL or
> uninitialized state:
> 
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
> 
> Found by static analysis of the probe() ordering and reproduced with an
> unmodified driver on a KASAN-enabled kernel.
> 
> Move ravb_setup_irqs() after netif_napi_add() and before
> register_netdev(), so the driver state and NAPI instances are ready
> before the handler can run.  Use out_napi_del for the new error path.

   After looking at the driver (and Sashiko's reviews) in some more detail,
I think we have (at least) 2 issues:

1) pm_runtime_active() doesn't fit the purpose of filtering out the interrupts
firing while the device is RPM-disabled as it lets the control flow to fall thru
to reading ISS in that case;

2) ravb_probe() seems to call pm_runtime_resume_and_get() too early (seemingly
without a need), before the driver is ready to serve the interrupts, i.e. before
it prepares *struct* ravb_private.

   Using pm_runtime_get_if_active() seems a remedy for (1), and moving
pm_runtime_resume_and_get() call after INIT_LIST_HEAD() -- remedy for (2)...

> Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
> Cc: stable@vger.kernel.org
> Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
[...]

MBR, Sergey

