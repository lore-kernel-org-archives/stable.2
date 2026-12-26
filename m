Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307773;
	b=gAAV2Melptwmnv7tLzKDmcZDtVVRVf2D7mxGfwH405S+oVHkVTQBDiuVy0Ch7JCqmXVr
	 pU1JbPAEocmqLNNwV2B6OROPn21Gif7ImhljML/+egskV/E3c3HCQ9SZlgz+M9D9uEJ0h
	 Of0DjPC2FJ6sB3WNYgfS6B3sdL49EHgdq6Sp5NLYVMuxa54AkdQ3iAlthhEtdf0dLWfOW
	 o6G7yfe1HxKrciTZi/DDJ5zSro6bR4pF2jZMBe5eLENd6XAUGuRN7A3Hbds2HoVr2Jgy8
	 uijk4OFMd1Y8RYeIBZ3URpATRsLOv8vB2V84/9oa3IKvKVzotoLqjAgLk+tNqNjsigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307773;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MvgIGu18nv4RM+iWi7IP3PT5IXRnP7vgLX213oCkeiw=;
	b=tKIf+vIbwmA1DWyGkzGBXJkJga+SCPLLSmC2zziBrMgLBkw0ndV4+x6hpVczez6wivHA
	 akD4em7Rjd2bP3DMX06B+1z0Bd1sELdL1384MuRjJQGlnL3CM0U69QsWjpTSsaT2TP9Da
	 r0li8jx2bzX4bk09xD+RqWuHVCJXZpT0Z/heZEovSiFGjw88ysvpfFthrXkv8wyQMlljI
	 VuevY/9WVdijHUO1LU8Ik20e15Nsq8Hb76fd4B0newWfkUGXdK6udqZrCI7X+uEUnUlVc
	 Sl+U65VAwSQmMi5/5Us1z9/3n/+za4t3KdV9zh/OnBuD/om54Byn3NhuT4vrDgFfD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=t3Rfp25n;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8753606A31F;
	Sat, 26 Dec 2026 17:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8753606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=t3Rfp25n
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 826E25340770;
	Sat, 26 Dec 2026 18:56:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1798307769;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=MvgIGu18nv4RM+iWi7IP3PT5IXRnP7vgLX213oCkeiw=;
	b=t3Rfp25niO4QkgiryU5C82/eH5KyZ5+y09/gtWtBSVM5a4nUDq6n9bObR4LhW//L7mNSih
	Am8BGk9BPJQyt9fikxdclY8uQwCU8ytDr7iyvFZ+r2bnFFS6B5ZqeFkbuIBKx94AN9CoTx
	1mRon1rXKdvOT0p9inh+txCPaMSeQ3o=
Message-ID: <18b0c791-8c48-486e-ad55-88e1cbeaccf5@ixit.cz>
Date: Sat, 26 Dec 2026 18:56:09 +0100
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
Subject: Re: [PATCH v3] nfc: nci: ignore unexpected CORE_RESET_NTF and
 CORE_RESET_RSP
To: Yuchao Zhang <ndaugoing@gmail.com>, Simon Horman <horms@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, oe-linux-nfc@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20260927132914.24648-1-ndaugoing@gmail.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 xsFNBF5v1x4BEADS3EddwsNsvVAI1XF8uQKbdYPY/GhjaSLziwVnbwv5BGwqB1tfXoHnccoA
 9kTgKAbiXG/CiZFhD6l4WCIskQDKzyQN3JhCUIxh16Xyw0lECI7iqoW9LmMoN1dNKcUmCO9g
 lZxQaOl+1bY/7ttd7DapLh9rmBXJ2lKiMEaIpUwb/Nw0d7Enp4Jy2TpkhPywIpUn8CoJCv3/
 61qbvI9y5utB/UhfMAUXsaAgwEJyGPAqHlC0YZjaTwOu+YQUE3AFzhCbksq95CwDz4U4gdls
 dmv9tkATfu2OmzERZQ6vJTehK0Pu4l5KmCAzYg42I9Dy4E6b17x6NncKbcByQFOXMtG0qVUk
 F1yeeOQUHwu+8t3ZDMBUhCkRL/juuoqLmyDWKMc0hKNNeZ9BNXgB8fXkRLWEUfgDXsFyEkKp
 NxUy5bDRlivf6XfExnikk5kj9l2gGlNQwqROti/46bfbmlmc/a2GM4k8ZyalHNEAdwtXYSpP
 8JJmlbQ7hNTLkc3HQLRsIocN5th/ur7pPMz1Beyp0gbE9GcOceqmdZQB80vJ01XDyCAihf6l
 AMnzwpXZsjqIqH9r7T7tM6tVEVbPSwPt4eZYXSoJijEBC/43TBbmxDX+5+3txRaSCRQrG9dY
 k3mMGM3xJLCps2KnaqMcgUnvb1KdTgEFUZQaItw7HyRd6RppewARAQABzSBEYXZpZCBIZWlk
 ZWxiZXJnIDxkYXZpZEBpeGl0LmN6PsLBlAQTAQgAPgIbAwULCQgHAgYVCgkICwIEFgIDAQIe
 AQIXgBYhBNd6Cc/u3Cu9U6cEdGACP8TTSSByBQJl+KksBQkPDaAOAAoJEGACP8TTSSBy6IAQ
 AMqFqVi9LLxCEcUWBn82ssQGiVSDniKpFE/tp7lMXflwhjD5xoftoWOmMYkiWE86t5x5Fsp7
 afALx7SEDz599F1K1bLnaga+budu55JEAYGudD2WwpLJ0kPzRhqBwGFIx8k6F+goZJzxPDsf
 loAtXQE62UvEKa4KRRcZmF0GGoRsgA7vE7OnV8LMeocdD3eb2CuXLzauHAfdvqF50IfPH/sE
 jbzROiAZU+WgrwU946aOzrN8jVU+Cy8XAccGAZxsmPBfhTY5f2VN1IqvfaRdkKKlmWVJWGw+
 ycFpAEJKFRdfcc5PSjUJcALn5C+hxzL2hBpIZJdfdfStn+DWHXNgBeRDiZj1x6vvyaC43RAb
 VXvRzOQfG4EaMVMIOvBjBA/FtIpb1gtXA42ewhvPnd5RVCqD9YYUxsVpJ9d+XsAy7uib3BsV
 W2idAEsPtoqhVhq8bCUs/G4sC2DdyGZK8MRFDJqciJSUbqA+5z1ZCuE8UOPDpZKiW6H/OuOM
 zDcjh0lOzr4p+/1TSg1PbUh7fQ+nbMuiT044sC1lLtJK0+Zyn0GwhR82oNM4fldNsaHRW42w
 QGD35+eNo5Pvb3We5XRMlBdhFnj7Siggp4J8/PJ6MJvRyC+RIJPGtbdMB2/RxWunFLn87e5w
 UgwR9jPMHAstuTR1yR23c4SIYoQ2fzkrRzuazsFNBF5v1x4BEADnlrbta2WL87BlEOotZUh0
 zXANMrNV15WxexsirLetfqbs0AGCaTRNj+uWlTUDJRXOVIwzmF76Us3I2796+Od2ocNpLheZ
 7EIkq8budtLVd1c06qJ+GMraz51zfgSIazVInNMPk9T6fz0lembji5yEcNPNNBA4sHiFmXfo
 IhepHFOBApjS0CiOPqowYxSTPe/DLcJ/LDwWpTi37doKPhBwlHev1BwVCbrLEIFjY0MLM0aT
 jiBBlyLJaTqvE48gblonu2SGaNmGtkC3VoQUQFcVYDXtlL9CVbNo7BAt5gwPcNqEqkUL60Jh
 FtvVSKyQh6gn7HHsyMtgltjZ3NKjv8S3yQd7zxvCn79tCKwoeNevsvoMq/bzlKxc9QiKaRPO
 aDj3FtW7R/3XoKJBY8Hckyug6uc2qYWRpnuXc0as6S0wfek6gauExUttBKrtSbPPHiuTeNHt
 NsT4+dyvaJtQKPBTbPHkXpTO8e1+YAg7kPj3aKFToE/dakIh8iqUHLNxywDAamRVn8Ha67WO
 AEAA3iklJ49QQk2ZyS1RJ2Ul28ePFDZ3QSr9LoJiOBZv9XkbhXS164iRB7rBZk6ZRVgCz3V6
 hhhjkipYvpJ/fpjXNsVL8jvel1mYNf0a46T4QQDQx4KQj0zXJbC2fFikAtu1AULktF4iEXEI
 rSjFoqhd4euZ+QARAQABwsF8BBgBCAAmAhsMFiEE13oJz+7cK71TpwR0YAI/xNNJIHIFAmX4
 qVAFCQ8NoDIACgkQYAI/xNNJIHKN4A/+Ine2Ii7JiuGITjJkcV6pgKlfwYdEs4eFD1pTRb/K
 5dprUz3QSLP41u9OJQ23HnESMvn31UENk9ffebNoW7WxZ/8cTQY0JY/cgTTrlNXtyAlGbR3/
 3Q/VBJptf04Er7I6TaKAmqWzdVeKTw33LljpkHp02vrbOdylb4JQG/SginLV9purGAFptYRO
 8JNa2J4FAQtQTrfOUjulOWMxy7XRkqK3QqLcPW79/CFn7q1yxamPkpoXUJq9/fVjlhk7P+da
 NYQpe4WQQnktBY29SkFnvfIAwqIVU8ix5Oz8rghuCcAdR7lEJ7hCX9bR0EE05FOXdZy5FWL9
 GHvFa/Opkq3DPmFl/0nt4HJqq1Nwrr+WR6d0414oo1n2hPEllge/6iD3ZYwptTvOFKEw/v0A
 yqOoYSiKX9F7Ko7QO+VnYeVDsDDevKic2T/4GDpcSVd9ipiKxCQvUAzKUH7RUpqDTa+rYurm
 zRKcgRumz2Tc1ouHj6qINlzEe3a5ldctIn/dvR1l2Ko7GBTG+VGp9U5NOAEkGpxHG9yg6eeY
 fFYnMme51H/HKiyUlFiE3yd5LSmv8Dhbf+vsI4x6BOOOq4Iyop/Exavj1owGxW0hpdUGcCl1
 ovlwVPO/6l/XLAmSGwdnGqok5eGZQzSst0tj9RC9O0dXO1TZocOsf0tJ8dR2egX4kxM=
In-Reply-To: <20260927132914.24648-1-ndaugoing@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

[...]

> diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
> index f5c9a8ab7ec1..81ba6011c027 100644
> --- a/net/nfc/nci/ntf.c
> +++ b/net/nfc/nci/ntf.c
> @@ -30,21 +30,57 @@
>   static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
>   				     const struct sk_buff *skb)
>   {
> -	/* Handle NCI 2.x core reset notification */
>   	const struct nci_core_reset_ntf *ntf;
>   
> -	if (skb->len < sizeof(struct nci_core_reset_ntf))
> -		return -EINVAL;
> +	/*
> +	 * Return 0 on short or unhandled packets so driver-specific
> +	 * notification hooks (such as fdp firmware patching) can still run.
> +	 */
> +	if (skb->len < 2)
> +		return 0;
>   
> -	ntf = (struct nci_core_reset_ntf *)skb->data;
> +	ntf = (const struct nci_core_reset_ntf *)skb->data;
> +
> +	/*
> +	 * If the controller reports an unrecoverable error while a reset is
> +	 * pending, fail the in-flight reset request.
> +	 */
> +	if (ntf->reset_trigger == NCI_RESET_TRIGGER_ERROR) {
> +		if (test_and_clear_bit(NCI_RESET_PENDING, &ndev->flags))
> +			nci_req_complete(ndev, NCI_STATUS_FAILED);
> +		return 0;
> +	}
> +
> +	/*
> +	 * Only CORE_RESET_CMD-triggered notifications (0x02) complete a
> +	 * pending reset request in NCI 2.0. Power-on (0x01) and proprietary
> +	 * triggers (>= 0xA0) must not update core protocol state.
> +	 */
> +	if (ntf->reset_trigger != NCI_RESET_TRIGGER_RESET_CMD)
> +		return 0;
> +
> +	if (!test_and_clear_bit(NCI_RESET_PENDING, &ndev->flags)) {
> +		pr_warn_ratelimited("unexpected CORE_RESET_NTF\n");
> +		return 0;
> +	}
> +
> +	if (skb->len < offsetofend(struct nci_core_reset_ntf,
> +				   manufacturer_specific_len)) {
> +		nci_req_complete(ndev, NCI_STATUS_FAILED);
> +		return 0;
> +	}
>   
>   	ndev->nci_ver = ntf->nci_ver;
>   	pr_debug("nci_ver 0x%x, config_status 0x%x\n",
>   		 ntf->nci_ver, ntf->config_status);
>   
>   	ndev->manufact_id = ntf->manufact_id;
> -	ndev->manufact_specific_info =
> -		__le32_to_cpu(ntf->manufact_specific_info);
> +	if (ntf->manufacturer_specific_len >= sizeof(__le32) &&
> +	    skb->len >= sizeof(struct nci_core_reset_ntf))
> +		ndev->manufact_specific_info =
> +			__le32_to_cpu(ntf->manufact_specific_info);
> +	else
> +		ndev->manufact_specific_info = 0;
>   
>   	nci_req_complete(ndev, NCI_STATUS_OK);
>   

Hello Yuchao, thanks for the patch.

Would it make sense to tighten it more with (diff a top of your patch)?
In case you sent v4, I'll take it as whole, otherwise I think I would apply this 
on top of it after merging.

David

diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index 107973b476426..1166d4c680ce7 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -26,16 +26,18 @@
  #include <linux/nfc.h>

  /* Handle NCI Notification packets */

  static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
                                      const struct sk_buff *skb)
  {
         const struct nci_core_reset_ntf *ntf;
+       size_t hdr_len = offsetofend(struct nci_core_reset_ntf,
+                                    manufacturer_specific_len);

         /*
          * Return 0 on short or unhandled packets so driver-specific
          * notification hooks (such as fdp firmware patching) can still run.
          */
         if (skb->len < 2)
                 return 0;

@@ -59,29 +61,28 @@ static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
         if (ntf->reset_trigger != NCI_RESET_TRIGGER_RESET_CMD)
                 return 0;

         if (!test_and_clear_bit(NCI_RESET_PENDING, &ndev->flags)) {
                 pr_warn_ratelimited("unexpected CORE_RESET_NTF\n");
                 return 0;
         }

-       if (skb->len < offsetofend(struct nci_core_reset_ntf,
-                                  manufacturer_specific_len)) {
+       if (skb->len < hdr_len ||
+           skb->len < hdr_len + ntf->manufacturer_specific_len) {
                 nci_req_complete(ndev, NCI_STATUS_FAILED);
                 return 0;
         }

         ndev->nci_ver = ntf->nci_ver;
         pr_debug("nci_ver 0x%x, config_status 0x%x\n",
                  ntf->nci_ver, ntf->config_status);

         ndev->manufact_id = ntf->manufact_id;
-       if (ntf->manufacturer_specific_len >= sizeof(__le32) &&
-           skb->len >= sizeof(struct nci_core_reset_ntf))
+       if (ntf->manufacturer_specific_len >= sizeof(__le32))
                 ndev->manufact_specific_info =
                         __le32_to_cpu(ntf->manufact_specific_info);
         else
                 ndev->manufact_specific_info = 0;

         nci_req_complete(ndev, NCI_STATUS_OK);

         return 0;


[...]
