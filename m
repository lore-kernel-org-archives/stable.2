Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808237;
	b=pxzioOBX5fR039dFwL0zYGBrCC2tViD011q4Ib7a8N+Mn3n5oMjM52lHjJ8cDy9VD5VM
	 GKQ+1SCTgcEUVT7JX6xJHwCqSWgOdjSDB/7jlf7tyzTjAxsMBUIq7BnpWN754Lbrw3/ED
	 O/HoBNXxO5uETakA1V0doh3pLJIELBc17BjdK77fq9cr0aKA445jORiFc0fVJX2nKtkPm
	 VgnecqaDfBE70+GfGxyLabiB16H/V0FaJ9BdpzABkPYPHvKr3U4P2nwjcH+jWESE2Fvtf
	 OIVn6kA3eChQxsqpgFiHcrfQDuoI+H99+zTlX+STfRtLTSkIVdiz+z5NeDYyvgrnMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808237;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=YlnRqCF8f42l31T1rYibC/KARFc+DwALbyQsVfel5gU=;
	b=s94tyCeQHzwy23tlz6kEBminxfBO4ZlvVgYhR9tlseWx15fIgih7wqMoILL8I1VpWSNn
	 ymZYvcjx+vkiyWW6NeCNYCUgsft9mUsB11bYC2v28HCwGSQVB4jFQG3I7TiwmF6lbnXbd
	 3mY7MsjHUaUYvm350wU9iGGcX8FqZ1+8PTwHL6S7MWZRnPIPeyLiafdbZGm+X+jZV5/eu
	 zMgAZOCNX5TYfHYnPhomNFw18NR5ecFxFbOHsUExoXErYNmYGRDSMoQvruYxaklxplqu/
	 gdOSCdiWoKvRX+vuPERltxkWV4pO45d6S4vq5mYO+c6Br0H8qC6yswgPcq3xRiwWSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hp4vJhAD;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2128D606A32D;
	Wed,  9 Dec 2026 09:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2128D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hp4vJhAD
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 056711477;
	Wed,  9 Dec 2026 01:23:46 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 677BA3F86F;
	Wed,  9 Dec 2026 01:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796808228; bh=O+9iUcnCCCh1TfNHX/V9jbGPcudM1VwgyRL5yaDo3pQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hp4vJhADGT2oEongqSRuSZXSZtyHQaF7RDTYZ7zvXXmRzHMNv4KS/p+nPdtd61ntR
	 TR5K92kVr+0xeRYhdPXvuJTK8FNbLtU8Qp0vlF9PFaKSP9SW+svnwIAAmvZ6BBgFkQ
	 S9P/SYTRNTkZaErcqG9nyJn1qst0aqHN5Grr/+XE=
Date: Wed, 9 Dec 2026 09:23:37 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: jbuck2005@gmail.com
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Guenter Roeck <linux@roeck-us.net>, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing
 SENSOR_CONFIG_SET
Message-ID: <axkeGUesWDN0TMXc@pluto>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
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
In-Reply-To: <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>

On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck via B4 Relay wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor

Hi,

> protocol. Platforms that implement an older version of the protocol,
> or leave the command out, still get the request from
> scmi_sensor_config_set() and fail it with whatever error their
> firmware picks. Callers cannot tell that apart from a real failure to
> configure a sensor.

Indeed nobody checked if the command was supported on all version when
this behavior was introduced, thanks, good catch...

...BUT if the protocol version is newer, since ths command is MANDATORY,
'leaving out' this command is not an option for the FW, i.e. the FW is
out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
and this should be flagged and not simply workarounded silently, because
in this way you potentially hide a FW problem.

> 
> That matters since scmi-hwmon started to enable every sensor with
> SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> such a platform it now drops all of them.
> 
> Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> scmi_sensor_config_set() without sending anything when it does not.

IOW while this fix certainly works, I think is the wrong one: you should
return -EOPNOTSUPP based on the detected FW version, NOT by checking
PROTOCOL_MESSAGE_ATTRIBUTES.

If by any chance then someone reports that their FW is indeed failing
anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
is not your case as of now right ?

> 
> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")

... this is the wrong Fixes tag since it refers to the SCMI HWON driver, not to
the SCMI Sensor protocol that you are patching here.

> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
> ---
>  drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
>  include/linux/scmi_protocol.h       |  3 ++-
>  2 files changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm_scmi/sensors.c
> index 8cc78393c..6ff377e35 100644
> --- a/drivers/firmware/arm_scmi/sensors.c
> +++ b/drivers/firmware/arm_scmi/sensors.c
> @@ -216,6 +216,7 @@ struct scmi_sensor_update_notify_payld {
>  struct sensors_info {
>  	bool notify_trip_point_cmd;
>  	bool notify_continuos_update_cmd;
> +	bool config_set_cmd;
>  	int num_sensors;
>  	int max_requests;
>  	u64 reg_addr;
> @@ -809,6 +810,9 @@ static int scmi_sensor_config_set(const struct scmi_protocol_handle *ph,
>  	if (sensor_id >= si->num_sensors)
>  		return -EINVAL;
>  
> +	if (!si->config_set_cmd)
> +		return -EOPNOTSUPP;
> +

Use ph->version as said above to return

>  	ret = ph->xops->xfer_get_init(ph, SENSOR_CONFIG_SET,
>  				      sizeof(*msg), 0, &t);
>  	if (ret)
> @@ -1164,6 +1168,14 @@ static int scmi_sensors_protocol_init(const struct scmi_protocol_handle *ph)
>  	ret = scmi_sensor_attributes_get(ph, sinfo);
>  	if (ret)
>  		return ret;
> +
> +	/*
> +	 * SENSOR_CONFIG_SET only exists from version 2.0 of the protocol,
> +	 * so ask the platform whether it implements it.
> +	 */
> +	sinfo->config_set_cmd =
> +		!ph->hops->protocol_msg_check(ph, SENSOR_CONFIG_SET, NULL);
> +

...so this is not needed.

>  	sinfo->sensors = devm_kzalloc_objs(ph->dev, *sinfo->sensors,
>  					   sinfo->num_sensors);
>  	if (!sinfo->sensors)
> diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protocol.h
> index 3f7cc35eb..c64803863 100644
> --- a/include/linux/scmi_protocol.h
> +++ b/include/linux/scmi_protocol.h
> @@ -510,7 +510,8 @@ enum scmi_sensor_class {
>   *			     supports it and if the @reading array size of
>   *			     @count entry equals the sensor num_axis
>   * @config_get: Get sensor current configuration
> - * @config_set: Set sensor current configuration
> + * @config_set: Set sensor current configuration; returns -EOPNOTSUPP if the
> + *		platform does not implement SENSOR_CONFIG_SET

Not sure that this is needed, the error is self-explaining and all of
these ops usually can fail.

Thanks,
Cristian

