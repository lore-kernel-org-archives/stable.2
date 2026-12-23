Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020924;
	b=WO0L5gUv63gO2QDvxlITKG/7b6E8Ezci85ahPPeijOfWLRPCfR/YEuEhG5ysORMQBCE9
	 wLDNP38IRY5RnscGjXFGjmGot1/NO1g+Flhz7R1v6ypIMOhulz+57qqYLgzB8ltVuwaoz
	 VGt9U5fVOjZ2I/s+4tVP2cMohSnB9JfdYdf/A35XdQ4v3fkWIlIpL1XSF3qeBlcD3+C5I
	 DDBNwCpSwb4lZml1J+TgIONR6ii6T51Wgi1N/Ws/OfBKo6ldqMQrBDqaBLAgNsKTIVFeV
	 JLCTMbKpqOy6FfiX9ZWo+vu9Ef+WD+iFZNf+WextT3vDiKFRsw+Dt3aFtVl/7wMg8Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020924;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qs1es/VuxmKX+KS/FWyW3EitTBLS4wwSr8PWuYUw+vg=;
	b=C/oP/jaCfrutSeiOsbseVPgeP3O9WEgog21dbwpoHS8MfuYHuHrjetd4mveXuoBQhyor
	 ZPH8eazbV/W1Ji2Wtp/UkeyxIOohNktEuvYQpzYBKEcoUMuUG/S3jBtiOl19PYYXloF1f
	 9HAKocdZz+LRy3/cg7ORnPg///HS6KOha02YyTcBGY/1s2xzXE1hsG9jifkU7/13JcCNF
	 zPds9nzyVeTBde1sdsnsZp2pSbDbPAfKn3SqzED8IiiBK9uBCdhxyVCPBeQosvhIyW6hP
	 q3O+0w/X6BtzpswFb8VLEe2VWzm4SW2T6VGgwpX5+HfB60quYPTBhzPp/7iRjKy3Inw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmEoibVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA9B606A31A;
	Wed, 23 Dec 2026 10:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmEoibVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0879A1F000DA;
	Wed, 23 Dec 2026 10:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020923;
	bh=qs1es/VuxmKX+KS/FWyW3EitTBLS4wwSr8PWuYUw+vg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZmEoibVFUiE/PBG2VXqZLYTTCtOfS6Z54xO/m8n6sN7SVnHbtzzAGSY6B6gVIuTXH
	 h4nueb6uWKq0Udq2NtKeORjd/j3/3HMZHN7pJGJF6q08WuPtp2/Pl50bpwrkQFtbe3
	 oNtcmmz6jtKAHxgtMh2btY2xofxmhO1cdbqWIahBLdDusS31zmm7YnM8qSYC/m9HKw
	 swi6oFRVDnESKOqEEjbqcwrt+vaT1asNC3RQZyU8NGiDHMqRN8TUALeuVpdHk5suBk
	 GDrZMG/OBCrapSuBNERaVitzSKc3Do2G8Z0aW11hyHZqyfxDCTVkw0x9ow2W82MoH4
	 4nmoqaUADdrMg==
Date: Wed, 23 Dec 2026 11:15:20 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <stefan.eichenberger@toradex.com>, Stefan Eichenberger <eichest@gmail.com>, 
	linux-i2c@vger.kernel.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] i2c: imx: acknowledge the count byte of an atomic block
 read
Message-ID: <ayuektpNqIPK-pIA@zenone.zhora.eu>
References: <20261116122707.1349139-1-mehmet.fide@gmail.com>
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
In-Reply-To: <20261116122707.1349139-1-mehmet.fide@gmail.com>

Hi Mehmet,

On Mon, Nov 16, 2026 at 01:27:06PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> i2c_smbus_xfer_emulated() sends the read message of an SMBus block read
> with a length of 1 and I2C_M_RECV_LEN. i2c_imx_prepare_read() clears
> I2CR_TXAK only for a message longer than one byte, so the atomic read
> does not acknowledge the count byte. The target stops sending, the rest
> of the block is read as 0xff and the transfer reports success.
> 
> The test for I2C_M_RECV_LEN was dropped when the read was split into
> i2c_imx_prepare_read() and its callers. Commit a5d0b9e32745 ("i2c: imx:
> fix emulated smbus block read") added it back to the interrupt driven
> read only. The DMA read never gets an I2C_M_RECV_LEN message.

I rephrased the commit log a bit. It was mainly missing an
imperative sentence describing what you actually did.

> Fixes: b460b15b3cc2 ("i2c: imx: separate atomic, dma and non-dma use case")
> Cc: stable@vger.kernel.org # v6.13+
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

pushed to i2c/i2c.

Thanks,
Andi
