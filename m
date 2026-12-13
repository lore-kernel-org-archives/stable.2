Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.154.21.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184801;
	b=1LVdSgiwizzD2Erm1Y2CP9QghoPyp8YR70g8ZS1WXq2CqHuKxFq9siUW62VhjIRNces4
	 uZV6By+OWMKk6qbWNCgllDifsIwpah6Nh7Tlm7oph7mrsATeTn1SWWNZIm9i9QZDmgI4D
	 DU3Jt1dvjN5LUhM3BF5lSPNzN9fRnrPM8DBs2Fi5wy7XOqWzE3WVW90kKLnp8zyjY3cRJ
	 D3tHOmbSbJcMfnyhMk62CqQw8pAUvpSCYcV/+SGvsoYo8ruP/gniFN8XS6CmsEQ0A06xa
	 4m1f/m50zd6uwd5EzXTa2ULx0tKfLmG2OyqFQ/19OttxmvRi5ugswnCTrgpihIyDzWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184801;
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
	bh=ByK3IRKJIridCBw3XWHcC2Ejg39sPmWFB9v2xx77yrY=;
	b=zqu2GzAKvc9UqU42vOUaauq+mzFho4/ekpEhu8hOOiZrvLk/CXWQs8PFxWKUz/xRgFrI
	 ob7JIuQEwUq5vORJPUxR3FVzawhXftucsWhkA+RvcAO3Et2mAKuTveRl0v+4VI2QGbDbp
	 WRXfQyK6UpvEo2tLtt2ti+BKgBhjr6GKBiqL5GDNqi67G/he38hPdht5WJX6SjQzj7oXH
	 6RllgYyPayCiV2pof4nEqUNE9dljFr4d3itNNrS4RFm0XgYRkbb+p3Ib2CWt32BJSQ8A2
	 j1CVT9UvSiywcye6looSeiQp4BvIUcwjchx2uxQDjUh7xwY8wvX7FT/0pasXocb2z+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=omp.ru;
	spf=pass smtp.mailfrom=omp.ru;
	arc=none smtp.remote-ip=90.154.21.10
Received: from mx01.omp.ru (mx01.omp.ru [90.154.21.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1F5606A32C;
	Sun, 13 Dec 2026 17:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1F5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omp.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omp.ru
Received: from [192.168.2.104] (91.78.22.199) by msexch01.omp.ru (10.188.4.12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.2.1258.12; Sun, 13 Dec
 2026 20:59:48 +0300
Message-ID: <3c048c87-58cf-4338-8885-8f9d84502b9a@omp.ru>
Date: Sun, 13 Dec 2026 20:59:47 +0300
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
Subject: Re: [PATCH net v2] net: ravb: request the IRQ after driver state is
 ready
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, =?UTF-8?Q?Niklas_S=C3=B6derlund?=
	<niklas.soderlund@ragnatech.se>, <netdev@vger.kernel.org>,
	<linux-renesas-soc@vger.kernel.org>
CC: Paul Barker <paul@pbarker.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Claudiu
 Beznea <claudiu.beznea.uj@bp.renesas.com>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>
Content-Language: en-US
From: Sergey Shtylyov <s.shtylyov@omp.ru>
Organization: Open Mobile Platform
In-Reply-To: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: msexch01.omp.ru (10.188.4.12) To msexch01.omp.ru
 (10.188.4.12)
X-KSE-ServerInfo: msexch01.omp.ru, 9
X-KSE-AntiSpam-Interceptor-Info: scan successful
X-KSE-AntiSpam-Version: 6.1.1, Database issued on: 12/13/2026 17:49:50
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
X-KSE-AntiSpam-Info: {Found in DNSBL: 91.78.22.199 in (user)
 b.barracudacentral.org}
X-KSE-AntiSpam-Info: {Found in DNSBL: 91.78.22.199 in (user) dbl.spamhaus.org}
X-KSE-AntiSpam-Info:
	omp.ru:7.1.1;91.78.22.199:7.1.3,7.1.4;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2
X-KSE-AntiSpam-Info: {Tracking_ip_hunter}
X-KSE-AntiSpam-Info: {Tracking_test_not_seen_ips}
X-KSE-AntiSpam-Info: {Tracking_test_seen_ips_negative}
X-KSE-AntiSpam-Info: {Tracking_test_seen_urls_domains_negative}
X-KSE-AntiSpam-Info: FromAlignment: s
X-KSE-AntiSpam-Info: ApMailHostAddress: 91.78.22.199
X-KSE-AntiSpam-Info: {DNS response errors}
X-KSE-AntiSpam-Info: Rate: 19
X-KSE-AntiSpam-Info: Status: not_detected
X-KSE-AntiSpam-Info: Method: none
X-KSE-AntiSpam-Info: Auth:dmarc=temperror header.from=omp.ru;spf=temperror
 smtp.mailfrom=omp.ru;dkim=none
X-KSE-Antiphishing-Info: Clean
X-KSE-Antiphishing-ScanningType: Heuristic
X-KSE-Antiphishing-Method: None
X-KSE-Antiphishing-Bases: 12/13/2026 17:52:00
X-KSE-Antivirus-Interceptor-Info: scan successful
X-KSE-Antivirus-Info: Clean, bases: 12/13/2026 2:01:00 PM
X-KSE-Attachment-Filter-Triggered-Rules: Clean
X-KSE-Attachment-Filter-Triggered-Filters: Clean
X-KSE-BulkMessagesFiltering-Scan-Result: InTheLimit

On 12/13/26 11:21 AM, Yuanfu Xie wrote:

> ravb_setup_irqs() starts the shared interrupt before priv->addr,
> priv->lock and priv->ts_skb_list are initialized, so a spurious
> interrupt can dereference NULL.  Request the IRQs after that state is
> ready.

   The new description seems too terse -- I think you should keep the BUG
messages at least...

> Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Request the shared IRQs only after the driver state and NAPI are ready.

  Why this passage after tearline?

> ---
>  drivers/net/ethernet/renesas/ravb_main.c | 12 +++++-------
>  1 file changed, 5 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 5a07cc0180d8..ddbf6004bdc7 100644
> --- a/drivers/net/ethernet/renesas/ravb_main.c
> +++ b/drivers/net/ethernet/renesas/ravb_main.c
> @@ -3057,10 +3057,6 @@ static int ravb_probe(struct platform_device *pdev)
>                 priv->num_rx_ring[RAVB_NC] = NC_RX_RING_SIZE;
>         }
> 
> -       error = ravb_setup_irqs(priv);
> -       if (error)
> -               goto out_reset_assert;
> -
>         priv->clk = devm_clk_get(&pdev->dev, NULL);
>         if (IS_ERR(priv->clk)) {
>                 error = PTR_ERR(priv->clk);
> @@ -3099,6 +3095,7 @@ static int ravb_probe(struct platform_device *pdev)
> 
>         spin_lock_init(&priv->lock);
>         INIT_WORK(&priv->work, ravb_tx_timeout_work);
> +       INIT_LIST_HEAD(&priv->ts_skb_list);
> 
>         error = of_get_phy_mode(np, &priv->phy_interface);
>         if (error && error != -ENODEV)
> @@ -3139,9 +3136,6 @@ static int ravb_probe(struct platform_device *pdev)
>         for (q = RAVB_BE; q < info->dbat_entry_num; q++)
>                 priv->desc_bat[q].die_dt = DT_EOS;
> 
> -       /* Initialise HW timestamp list */
> -       INIT_LIST_HEAD(&priv->ts_skb_list);
> -
>         /* Debug message level */
>         priv->msg_enable = RAVB_DEF_MSG_ENABLE;
> 

   I fail to understand why you kept the hunks I asked you to drop...
   What does moving INIT_LIST_HEAD() invocation buy us? It gets executed
before the (moved) ravb_setup_irqs() call anyway...

> @@ -3180,6 +3174,10 @@ static int ravb_probe(struct platform_device *pdev)
>                         netif_threaded_enable(ndev);
>         }
> 
> +       error = ravb_setup_irqs(priv);
> +       if (error)
> +               goto out_napi_del;
> +
>         /* Network device register */
>         error = register_netdev(ndev);
>         if (error)
> 
MBR, Sergey

