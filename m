Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.169.186.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286634;
	b=RIxbjsyvcBA/2PsFdfDZiTgJ9LqnqWaudGIBk6VzM1d5818ONI76Cld99dcAcTmMWl0J
	 yY98I9EF4Ahiuo09Z5RN9yjg+WAk+n2PlgXfFXMByIrj8kgq4nQpTtnOXwpdHFhM26Ar4
	 MqySIZF+ldJ9ETeuWBj/QXhrmO8gKyaRerZr3jSBbR+MhRxnHDekhfvIZn/22LBfOymu8
	 lSsctE/RzYZd0A1GQLioq2Cdj89xL6lUO/MIHly2KRKSPcdkgeVPTdP2mnRR8NTCXdqE3
	 8V9Gwu+bMjMLdRdL/okIzwi+72JuXHfDGcq4ILj2SHrQDhePMBes5Hga9slQMqX94BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286634;
	h=DMARC-Filter:Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:
	 X-Spam-Level:X-Spam-Status:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wzxLWbnzC4vcqVkau2LDFrSzvA8w97+/Vt8J9wtHV/E=;
	b=OLSWDqgwGPIo8AVxDEdrGb3TunQ06N/EaQ7p2c4NO51TZUxeXVxopEzQW0q+bd/sngZH
	 vW8A+BK8PziakWYjOvd4NQ2JL6G/7nfAM2vPhhr/vk2d/+83MxbkhLPzzxUrox5PQEWSI
	 viZyAxaNpqZsrv0wLq4IpRNqQNB7XT023Kcoeu4Cn8p23d4l4bSstlS+uBRT0pviXlCdq
	 tMRqTLeev9MJChm+ldvPUJm1CGuXhvTcQvMSC0gXJ3A9zRrRxt0v79eXhZu44mTT9b1S/
	 NLdyEjeiGXBAgTZvlwOnaVSzvRdue1ujgQXjgC7t0MCdSIGq1/g1tANgkiS8/0iw/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ems-wuensche.com;
	spf=pass smtp.mailfrom=ems-wuensche.com;
	arc=none smtp.remote-ip=81.169.186.156
Received: from mail3.ems-wuensche.com (mail3.ems-wuensche.com [81.169.186.156])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E39606A336;
	Thu,  3 Dec 2026 08:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E39606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ems-wuensche.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ems-wuensche.com
Received: from localhost (unknown [127.0.0.1])
	by h2257714.serverkompetenz.net (Postfix) with ESMTP id BB957FF39D;
	Thu,  3 Dec 2026 08:30:24 +0000 (UTC)
X-Virus-Scanned: amavisd-new at h2257714.serverkompetenz.net
X-Spam-Flag: NO
X-Spam-Score: -1.902
X-Spam-Level:
Received: from mail3.ems-wuensche.com ([81.169.186.156])
 by localhost (h2257714.serverkompetenz.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id k7t1RPGc8zbo; Thu,  3 Dec 2026 09:30:23 +0100 (CET)
Message-ID: <a2b5ea55-f164-4c64-a445-e04e4ec9bd82@ems-wuensche.com>
Date: Thu, 3 Dec 2026 09:30:16 +0100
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
Subject: Re: [PATCH] can: sja1000: ems_pci: fix UAF in channel cleanup
To: Guangshuo Li <lgs201920130244@gmail.com>, support@ems-wuensche.com,
 Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol
 <mailhol@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Sebastian Haas <haas@ems-wuensche.com>,
 Markus Plessing <plessing@ems-wuensche.com>,
 Wolfgang Grandegger <wg@grandegger.com>, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261026122616.97845-1-lgs201920130244@gmail.com>
Content-Language: en-US, de-DE
From: Gerhard Uttenthaler <uttenthaler@ems-wuensche.com>
Autocrypt: addr=uttenthaler@ems-wuensche.com; keydata=
 xjMEX403ExYJKwYBBAHaRw8BAQdAH6upjEl2+fBvb38To5YR8klmnWYXE1u5M/0v/QnkELvN
 MkdlcmhhcmQgVXR0ZW50aGFsZXIgPHV0dGVudGhhbGVyQGVtcy13dWVuc2NoZS5jb20+wpYE
 ExYIAD4WIQTrRfhAsMbl/BVv403+3nQ8qXRlmAUCaPYFHQIbAwUJEs97TQULCQgHAgYVCgkI
 CwIEFgIDAQIeAQIXgAAKCRD+3nQ8qXRlmAANAP41+F5yBM/kf6uc+9SWBob0IEya5+7P87KN
 8Q9dE9Q96gD7BoqcfF/raO3h4gBjIwNjBUYmWbqg6vODZeb3rAsMVgDOOARfjTcTEgorBgEE
 AZdVAQUBAQdAfs9kl+aq5aF434/hOTQbwOMaIZokybywksE3CAj1qyADAQgHwn4EGBYIACYW
 IQTrRfhAsMbl/BVv403+3nQ8qXRlmAUCaPYFHQIbDAUJEs97TQAKCRD+3nQ8qXRlmJlBAQCJ
 Kt3liosVXj0P7rw9TJ6D91SUPqBe/GngUWuYnGfoEwD+KYiyt+bNpyidkBHf8zCLx6e65NNh
 fS5LhYsNr8DFbAc=
In-Reply-To: <20261026122616.97845-1-lgs201920130244@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Acked-By: Gerhard Uttenthaler <uttenthaler@ems-wuensche.com>

Thank you Guangshuo Li!

-- 
Mit freundlichen Gruessen / Best Regards
Gerhard Uttenthaler


Am 26.10.26 um 13:26 schrieb Guangshuo Li:
> When a CAN channel is absent or register_sja1000dev() fails, the
> driver frees the network device but leaves its pointer in the
> card->net_dev array.
> 
> The cleanup path iterates over card->channels, which counts only
> successfully registered channels, while the array is indexed by
> physical channel number. This mismatch can cause the cleanup path
> to access an already-freed network device and skip registered
> devices at higher array indices.
> 
> Set the array entries to NULL after freeing their devices and
> iterate over the entire array during cleanup. This prevents
> use-after-free and ensures that all registered channels are
> properly released.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: a61a8423c71d ("can: SJA1000 driver for EMS PCI cards")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
> ---
>   drivers/net/can/sja1000/ems_pci.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/can/sja1000/ems_pci.c b/drivers/net/can/sja1000/ems_pci.c
> index 986fc8786fac..ff680486a299 100644
> --- a/drivers/net/can/sja1000/ems_pci.c
> +++ b/drivers/net/can/sja1000/ems_pci.c
> @@ -213,7 +213,7 @@ static void ems_pci_del_card(struct pci_dev *pdev)
>   	struct net_device *dev;
>   	int i = 0;
>   
> -	for (i = 0; i < card->channels; i++) {
> +	for (i = 0; i < ARRAY_SIZE(card->net_dev); i++) {
>   		dev = card->net_dev[i];
>   
>   		if (!dev)
> @@ -399,6 +399,7 @@ static int ems_pci_add_card(struct pci_dev *pdev,
>   					"Registering device failed: %pe\n",
>   					ERR_PTR(err));
>   				free_sja1000dev(dev);
> +				card->net_dev[i] = NULL;
>   				goto failure_cleanup;
>   			}
>   
> @@ -408,6 +409,7 @@ static int ems_pci_add_card(struct pci_dev *pdev,
>   				 i + 1, priv->reg_base, dev->irq);
>   		} else {
>   			free_sja1000dev(dev);
> +			card->net_dev[i] = NULL;
>   		}
>   	}
>   

--
EMS Dr. Thomas Wuensche e.K.
Sonnenhang 3
85304 Ilmmuenster
HR Ingolstadt, HRA 170106

Phone: +49-8441-490260
Fax  : +49-8441-81860
http://www.ems-wuensche.com
