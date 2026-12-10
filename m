Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928404;
	b=Tt9t0e1vedPcFtkM11QNrL0TQt3hVnINOoVEQjax2x+/KNwJcX0/mci0W5Xlq/oFRBEs
	 tCmgPv2N6lc96fLK1BsKoE/CchPHm15bqVB5UoBZM+E3WNPvqEwS93Lh5WQR/jr9uAr51
	 0gZ0ARCX+TUU+X7CrhSgE7e1yKN8oNg8ACl8FifJcT/xaCE7LHKIhAZtXPfCJ6iT5syjn
	 kpGqy4R5yokPrksH2F6PKmONLhsqMFQyllsOTT+RLgIv35Vm/OXF0S7PXfLuEUasEBFuY
	 DkbhlOVnUST0k4Mrq+scKRUDmNoQ8h6NxGTBpckziYOzyL9Rf3lvTXknbWc71QX1tQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
	b=Np+zhNtTgOjbjKb34RKg0xd7kFXwidHddL0y5q5UZMvz/V2PLYFhpuDU/DVVZL3S1EwH
	 IVkO4zPeYoSmsafaIoZV1k4u2UqJ4mRMpB9JWw+DIODxS/7JhMPWbegIMwEA/l1tDnzTj
	 acWpyj2VNlx3RR1A6JVUezEMphhEkA8dNbpT8gMg+HoGy2yp0kgdS0ERGTKb3f2C+/7g3
	 EZEM1AmTbNUQxTl+BlNV2gyVDJTkSG+yaqk0r1w0GqHEpauBm0IK/ZI+u5MUVpCvxv+YD
	 /coZGuueJ3Ecxwg0qby6uFuuQaAfbokxikqG5VZ1R5Y5fOJXghZsE1cNuQEwa+tdCIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7MzThuf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RKMQ7AH/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7208B606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7208B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7MzThuf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKMQ7AH/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIWxAv2509702
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=; b=N7MzThuf9nq83wHu
	4/t78+ZYQ/QZonQk8wvi1+V0oi6p9KUBneB3VCEV5dP34PnHyYWWkh8aXpitQ5k3
	Kaz3d8Mm/DK0MWJjihteKLq2wMhVaXrGDlvmpGPClxkeFK3hwG7F7LBy2h4PTpOz
	ItLSllH7yXTmwMW9Ne6aD7ENrJ3LcvoVFHKWprSEYcwnovWgDzglVQAGUpp+VT9p
	o5R2FMKR0XdZTTOwF5LDMf1c2Fwc5+tcKGcY/UzgEVSClu9vG6ftBZQSy7KIoCtE
	h7t4+DYT7Fcd8YvXKOf3MO2Vdmk3Epl0iimQ19PQ+/nDYyFHmDsGTLCs6aKaRSbT
	4jPS7w==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ehpb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:46:42 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so428868c88.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796928401; x=1797533201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
        b=RKMQ7AH/mUqGT3slcJIrz+6gF1MdxRnWTS6bJH6FH6iazi5+tHl3rRnf9p2W1IIfhw
         9TaAeWMCScS/8Y+sjhPuzyDnWts5FqwofKuT/x8yeiMD7s7msibbP61AYK2EC4slDcfA
         SBquqy98zaTAuCRR4ictcTHm9NBntTopnieqJntG/BTzjmEHTFdTol9jqVLdi0xOBjs+
         tsvAWd5MjMu5yolGjM80yBbetP65tsrRzJqQ246pfI/xv+ezJlOulReB4q//NtHJkIL+
         SEX+1w56Uq6n8rgJrdeUQlbv6Tk8JUufRYzreQdTZFtVlpX2dAGmPiq7ZLgBBWgz0Zyk
         zIAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928401; x=1797533201;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
        b=0VyWERvuYjEoLl4R4uEAZsK6PyjD3m5dFygaqbk4sbZqkx0XwZqJAK8nFjlFGJCIM2
         4RMEoXr/1ioTZDArwCDJNzNiVhs6mflhqN++ZX8i6cyTLLU6pUjzhQwYEzdKXHbOxrzt
         PjIu+m8RxR3INubGqy7LlDD3lf6ZqdPo8zoAhJffl97cn8IQDxmRzNJUbOWldTK07BkM
         jq1/JZRnSskYwMHV9+s6f40B7z6Cwjkldv7TrtXlAYedkUtyYGnQCE8Cc1kPS2JDMzUf
         lutP3RYpiwCsFF9qRrHVWa64cDQJ5orKR4Shy28UHsXi3x4JCaOaNo7cORFWz2Otx0yi
         jBaA==
X-Forwarded-Encrypted: i=1; AL+hErH0yPGUVh0GjrPLX+eTMknoqL3Ic2DN0y5amgJLh+HgPsZ0hTEUGCbOQWXHEbf+0CqdUVuuzh0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K/w7Mb44MnN67KV0O9tqnT/cFPdooEOnuRzz2yLO8NlMdiX0J
	HDEkRWVEt4Wuf9HFJBgiAOeNTEL6m4w2WKZE8YY7iouO898ebfGfD2dSI/halNd4julyuCwExLV
	AWafxLl/a/buV/tP95uK4Rw/M6X8qY4jxfYXS6pjLF5WJ/FWa9AYFMMsLWUI=
X-Gm-Gg: AZFdTZf3z3lWLBqErveqrN/GrZ59WuQgL9yFZxjhaMUq22C3D/b2qjgkdv0ZlECXLBx
	2aWkkY1ynzFWCeoZdJADUsuensZfZZoiO8L9PK3mVdZ9Kj9H+IJSA/CyOC1ajTFTrE1O8KVsWYI
	HwGWwN5bqfn0ISEe5KOsLFnTOoGLVjpycLmP4AFDfKRLYsluHF8+5RnSzaY6pOTMNBFL/+ZUueO
	P0skFbocZSaLu0JQIbpUX80YIAvgLVk8mAp6nlZu6aE4eti4qI+EByRgpdSnz+I6I4ChqExvCF+
	9YImAlZEqkTORX+EwQEcS6bKTlM9I3DZ1yk4OGYzZOFvLsW9DYqYSpwOlAtpkez+9OM/rIn84FV
	SBQR9cKwh7VMgsaP0TavzY71dBJFhywPb9sK9sCTpRQ4W3AC/+gdt1RDFQ2imm3KCeuecVeCpLw
	==
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr437154c88.1.1796928400889;
        Thu, 10 Dec 2026 10:46:40 -0800 (PST)
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr437122c88.1.1796928400142;
        Thu, 10 Dec 2026 10:46:40 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b615761ef3sm294712c88.11.2026.12.10.10.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:46:39 -0800 (PST)
Date: Thu, 10 Dec 2026 10:46:36 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland
 <samuel@sholland.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 6/9] mailbox: sun6i-msgbox: Free IRQ before disabling
 clock on teardown
Message-ID: <20261210104636.00007e4e@oss.qualcomm.com>
In-Reply-To: <20261210142101.2525555-7-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
	<20261210142101.2525555-7-lee@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1af392 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=waC51jCjZnUow5u_IrQA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NCBTYWx0ZWRfXxgjuJOdklj1Q
 9GQc3yy3IS5pDxwAGDLTgMK+GOxBJjA7I3JcG9qff+Enlwf5M6XVY1An9EAUi9IVGhkTMY65tVN
 uLh7WRGxjVNWiLLLyHHB4KxAnTM7G9k=
X-Proofpoint-ORIG-GUID: K7nlz0TAcG5M1tzFEASUHJOSjMySr7d_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NCBTYWx0ZWRfXw0FCe3c5Ph8x
 3aqPwo2L8YSrMsyRGDZpx/fdpZ/rfccpqvtWcQSDcUPzPWsQDAxb8TZxNgYnbFUU2FDBhD6bBR1
 51mdQ3Ph+e2FDpzRiP8UbElwSLtwMrqdGzKEOPyYWOzDcHJICnJsH7yKmoajHntE/6Ti5DdOwjw
 oH/5nCZbVlnE60k+cB/3RaFzCWDHSkPpaST+BMcH4B7+KVPKN+saQ2qvNyaFPYYxiu8r+QTqdkU
 SZM5za15jKQ9Bn1kV05skS7qRho+4RSfd3saeQIQeh6wbU/IUatge9ee/ZRUXJ4CpArKhYYiQgq
 XOYmXF7z8QQKYGn+cMoLVXd7A2VtN/gt8K1ikX0Ol8MXljwN9jMXYGn51C7k6Y+s0ApFXvJCgrZ
 ob7Wqd5glufTZpsfeTSbsBiBFrT+qQwjjEaL9GDjVOWNmrBTwyr6eCVcDoL8/wpEpytgb0/SBMP
 hxaedPWzPVNe95d3FvQ==
X-Proofpoint-GUID: K7nlz0TAcG5M1tzFEASUHJOSjMySr7d_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100074

On Thu, 10 Dec 2026 14:20:28 +0000
Lee Jones <lee@kernel.org> wrote:

> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
> 
> Retrieve the IRQ via platform_get_irq() and register it with
> request_irq() after initialising mbox->controller and mbox->lock, then
> explicitly call free_irq() before disabling the clock in both the probe
> error path and sun6i_msgbox_remove().
> 
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0611
> Cc: stable@vger.kernel.org
> Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> Signed-off-by: Lee Jones <lee@kernel.org>

Dumb question from a drive by review... (waiting for an LLM :)

Is the mbox->clk used outside of probe and remove?  Doesn't look like
it and if so why not devm_clk_get_enabled() instead of manual enable.
Fairly sure that resolves the same ordering issue as what you have
here and is simpler.  An not particularly adventurous follow up
would also use devm_mbox_controller_register().

If not, this is fine.



> ---
> 
> v1 => v2:
>  - Collect Reviewed-by tag from Chen-Yu Tsai
>  drivers/mailbox/sun6i-msgbox.c | 22 +++++++++++++++-------
>  1 file changed, 15 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
> index 1cbc4d478beb..4c5669035420 100644
> --- a/drivers/mailbox/sun6i-msgbox.c
> +++ b/drivers/mailbox/sun6i-msgbox.c
> @@ -12,7 +12,6 @@
>  #include <linux/mailbox_controller.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
> -#include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
>  #include <linux/spinlock.h>
> @@ -48,6 +47,7 @@ struct sun6i_msgbox {
>  	struct clk *clk;
>  	spinlock_t lock;
>  	void __iomem *regs;
> +	int irq;
>  };
>  
>  static bool sun6i_msgbox_last_tx_done(struct mbox_chan *chan);
> @@ -255,11 +255,6 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
>  	/* Disable all IRQs for this end of the msgbox. */
>  	writel(0, mbox->regs + LOCAL_IRQ_EN_REG);
>  
> -	ret = devm_request_irq(dev, irq_of_parse_and_map(dev->of_node, 0),
> -			       sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> -	if (ret)
> -		goto err_disable_unprepare;
> -
>  	mbox->controller.dev           = dev;
>  	mbox->controller.ops           = &sun6i_msgbox_chan_ops;
>  	mbox->controller.chans         = chans;
> @@ -271,14 +266,26 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
>  	spin_lock_init(&mbox->lock);
>  	platform_set_drvdata(pdev, mbox);
>  
> +	mbox->irq = platform_get_irq(pdev, 0);
> +	if (mbox->irq < 0) {
> +		ret = mbox->irq;
> +		goto err_disable_unprepare;
> +	}
> +
> +	ret = request_irq(mbox->irq, sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> +	if (ret)
> +		goto err_disable_unprepare;
> +
>  	ret = mbox_controller_register(&mbox->controller);
>  	if (ret) {
>  		dev_err(dev, "Failed to register controller: %d\n", ret);
> -		goto err_disable_unprepare;
> +		goto err_free_irq;
>  	}
>  
>  	return 0;
>  
> +err_free_irq:
> +	free_irq(mbox->irq, mbox);
>  err_disable_unprepare:
>  	clk_disable_unprepare(mbox->clk);
>  
> @@ -290,6 +297,7 @@ static void sun6i_msgbox_remove(struct platform_device *pdev)
>  	struct sun6i_msgbox *mbox = platform_get_drvdata(pdev);
>  
>  	mbox_controller_unregister(&mbox->controller);
> +	free_irq(mbox->irq, mbox);
>  	/* See the comment in sun6i_msgbox_probe about the reset line. */
>  	clk_disable_unprepare(mbox->clk);
>  }

