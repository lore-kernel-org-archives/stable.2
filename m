Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373097;
	b=DVkPg1ldGyD5d/lRCGwnuSKlHzMM318Cbt2E6+H9v6Yhbpfv5x6v4ssjS5aGT1ZgUuWp
	 6Xlv0TjYHSvlNztv9R3rauEJHcj+OaIiVbN1xkvt7fqj9r7f+7x78gKOVQ9caXj/ShFIw
	 5BynZpS+z+RU1hYxn289pTSVnoZWkBO/pdTBbgrmSCUBdFwR8v3BzIGrry15CAhxAZirj
	 zcD0Po3CWlaKDz6bSd4DCIs2gjqqgktJZT9uk6c59PUAhTpOceFKwo9AQ2k/fdrGtWNjn
	 TeZdgp49pm51cVrO35WnnFx8IruuWVlbXewm4918dpty01qusThj7Ro2ifY8NaA7iMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373097;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=LSPPTMxQF3xRYssmnj/fWcWt4bwQajJ9xMVG5c7+TaU=;
	b=cIIcPY90a0/4G1MzZ5xzanSb7kwvDG8xygkmYO3SxJ7TZJHJ8vH054qzOTT+0qaZXJ3Z
	 uxIhipfEVGeeoVQtWpKGRBNv0fq0ED13JupCvFWmfPp6xHkQRqrdSgQPhnp7I8j5RVeuX
	 vwGMN4N45Bcl1eLdnrO8VJXKEyRHy1bz2b3eP7awO1qqo8DVn0Cw9RN6z0rHhxsMLDug5
	 Y8rWICmqyFeMrPLAF6OI/wk4cRQ3VYVmOJAFmnVgBpFtH9Ruls+ieJ96RvHzuwtRjmzjk
	 wiWVKdYQzuyXHPXAHgTLpfO0XG9/C8h95yRiL8tjx1hUuO7A+AQTtfpCgtVK/sunEvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=qIFsqBfF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FNoNGSxD;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA98606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=qIFsqBfF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FNoNGSxD
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A3C6E14001D3
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:18:15 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 17:18:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797373093;
	 x=1797459493; bh=LSPPTMxQF3xRYssmnj/fWcWt4bwQajJ9xMVG5c7+TaU=; b=
	qIFsqBfFOaguYJAVobotUrWt5E5TKxYZyV4qw2WGT5GJ/931w8IxgCpFiBZR68Xn
	rBb2gF/W8UaD+/f5eovM1fOwsiJL80NCiJ629utX6M44AmMup8Rfk5IR3lT6YuWB
	k3I52oFMaAsNFa/xiXg4E+gQSRN4+MCD7lWuA5z9OCTH/Zg8TJfNVdK9rTc2jbdC
	kdHD0eUIkFT5bS3u77xhfJLu5kTCvv6i3IUVWXL1LirYyK65r4jIxGDeBZNUjeBD
	QCNNhipOXqf9tq3mrpxG1bB1tFNpFvbErW/g1cIg6p6M2dPd5d6izg0haB4Ie0Zc
	cbM5MhVKP8K1txgAygnVhQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797373093; x=
	1797459493; bh=LSPPTMxQF3xRYssmnj/fWcWt4bwQajJ9xMVG5c7+TaU=; b=F
	NoNGSxDf9TjqrfYH4o7+zUPq+IRs5KMIFn8/Z22uXa5G4rSCKJ3TVWVAmdkaTD6x
	GCQYHmACStMPOdjg24ir4o+SgkhI1mj6tBPadQZM6GuNx4R18p2coq3HAeh3hg4Z
	A3Dbu7V8No+DAFTDHTFij51qoupE30TlgrjJ485GS4+yyckB737HITEpjv1i361y
	a8fivLhAJfQT9pZ4mGVamRUo3lRqSPfmbFZihSPcqsJ8Jji78wAwdQGqvWvnBjDq
	yAtMzBl21mP6Iv/ExnRtPVGlieXTscTxF00djGhDN7W5jhgLcGf3u7IkJmHyYAKn
	ZCXdFA+k7kZvcrW/VEXEA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797373093; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:W3linPtwdmvvFC/7wHS2YUK3Qo94NQpLrSJerm9I8mxPXZe
	Sb9qNb9FQ1sdYfrovC1INp09/5THe8LSC4qVzhpZcLyXUpO1NYIqwq83biVoDUSJ
	/eR60jjNSrIh9y67qI/WRNydGlDIwO7QV1Wa9WXA2gNxpwhWyDfMaucqQ9Z9EURS
	5PNxqo1XMpOJR5gyoC3qz6fLuyS8n0LmJAij9GfZpo3Jk1wj+97XD5ZoTdgpWvLj
	8OEZMRKt9Kt/Wfg7SR0GHK2LZhj7ikN56PabXN9UIBuiC77iOiwEgzQTNO2j8UNC
	fo0QF5fj+W+oNn5tEt6gKekA9raNi72AqXf7mNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZPwG4IfO5T995snB01GbAKpz4U3unGI6BtrmzMab+3s=:1iALTklkpZGOW4hBI0gMdbG95Y+A739ClxgnBqRzK5g=;
X-ME-Sender: <xms:pLwha5YRElut2WFTO3Xl_5oim75DbBWBiQvveYkALVw22SbcCuMMTA>
    <xme:pLwha7MUVSiOiKigU40YVVw8j20ZMqbzRjhcjKiCjdYOP8wcUKvfG3AGQBNKoe-Cf
    icDwz6ySX98NJfce1OSsHixKfJxn2GXq3OeNEnTlZCdk6EtQXjsYdo>
X-ME-Proxy-Cause: dmFkZTGWqXiBvgVE+O2V3e75NfYlMntxA71CKrv5IWokO9CGX4fLDbQKDnIE7LLx5LSGM2
    RD+CK8+QWzqRxrgrflynn9j/i76nrHT1F3DHWcTpfCfaCkxytDFjjOI9oGEgM+KMPZO0ny
    eIk1/Wh/k+NkWCOnbjWk7jmVNetROLPMjmBGN3rmdtX5PmIhUSxupFy+6ReZggAWlvVcT+
    6rROmeNEokJxI68fhbfUenN4QX9dWoYicbix2oJw55LC14r8RA+K2SIiaQbV6LpMqVQOqg
    zIDyxHau8/B3PfK4HKM3POak2CYp/ZIb4FbNBlg8opUv0eW8uOCx17gU93YCZyqnWTaWnW
    0Go48GMBjriSF42QdxhTpSjD9p7j54zQfcxI+H6PHU/xwyzmr+SkOPa6mxwATaJObcrSpN
    0jT/TlAO5SVXqcxMaWJPBlx/e/SldlLUsMFDlPwhkCNpOxfqwv1fCGhxgOOb5DT/F0opqB
    yuzxM/BE1hhnAwvi5A4FF2SsDNL3L5yx43ZpPvSrQw5RMI5yFdCELtyUviO7n/uJh/Xbbd
    2gINgQLwRJKtsyANe+ije3UCidoEiyGhP1g40OPeFPoQ0HsDLqNIkMCBzZTlRTUMG4b762
    LYsafRRhdSiBzGHdbAGUHGZ02sJFwJidATjXlSOZsyzMdb+Grls8tJ3GPtYg
X-ME-Proxy: <xmx:pLwha1W11YUkvPIbEq3PDNEQBkynRFSsA7gWalZ6WR-dslV9jARRFg>
    <xmx:pLwha1C3q_iQ61g56sKUSk4_ePcc-aY9a1o3IGe3AlKc6Vtrz2UrNA>
    <xmx:pLwhayfyuRmuAOlm3XO4-A17UIFKEpqjxoDfq6vBX1glP4mLhwJ5aQ>
    <xmx:pLwha8qXWUUKf8cl4G1XM2-gLZRVFNP92Lkr7QW5pudh9ydKvab_6w>
    <xmx:pbwha7w6ZTWzEHPb-TiZaLNQ8F_0GYFmxxjqIkB588QaikELXXDs40Cy>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8BA762C00085; Tue, 15 Dec 2026 17:18:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AjT8BP_GmRjN
Date: Tue, 15 Dec 2026 17:17:52 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>, "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Armin Wolf" <W_Armin@gmx.de>, "Jonathan Corbet" <corbet@lwn.net>,
 "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>
Cc: "Vladyslav Karpenko" <karpenkovladyslav227@gmail.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 Gabriele <rocchiagabriele@proton.me>, stable@vger.kernel.org
Message-Id: <b5e68c8d-787e-42eb-963c-057b00c6fabc@app.fastmail.com>
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add
 simulated PWM control
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 13, 2026, at 12:12 PM, Rong Zhang wrote:
> Fan monitoring and tuning through lenovo-wmi-other is of limited use in
> practice. Fan channels are hidden unless the firmware provides
> LENOVO_FAN_TEST_DATA, even on devices that advertise working RPM
> attributes in LENOVO_CAPABILITY_DATA_00 and return live values. The RPM
> constraints from Fan Test Data are consumed as-is, so meaningless values
> produce nonsensical fanX_min/fanX_max and confusing tuning behavior.
> Some firmware uses U32_MAX to signal that a reading is invalid, which
> the driver reports as a real RPM. Finally, the only tuning interface is
> fanX_target, which common fan control tools do not support, and its
> 0=auto ABI is somewhat confusing.
>
> This series fixes these problems and adds simulated pwmX/pwmX_enable
> channels, so that standard userspace fan control tools can drive the
> fans. pwmX is linearly mapped onto the fan's RPM range, and pwmX_enable
> provides the usual full-speed/manual/auto modes.
>
> Patch 1 fixes visibility of firmware attributes that are reported as
> supported but return 0 at probe time. Visibility is decided once from a
> runtime value, so attributes such as gpu_nv_cpu_boost are currently
> hidden forever depending on the active thermal profile. Prefer a mode
> that returns a non-zero value to keep the existing behavior, and fall
> back to a zero-returning mode only when capdata01 reports full
> VALID|GET|SET support and a valid zero-based range.
>
> Patches 2 and 3 harden RPM handling: Fan Test Data is sanity-checked
> and rounded to the RPM divisor before it is used or reported, and
> readings above the maximum representable RPM are turned into -EIO
> instead of being passed through to userspace.
>
> Patch 4 keeps fan RPM telemetry available on devices without Fan Test
> Data: readable channels are probed once at registration and exposed
> read-only, while channels absent from a delivered Fan Test Data list
> remain hidden by default so dummy fans stay hidden.
>
> Patch 5 is a mechanical cleanup that replaces the open-coded HWMON
> channel arrays with a helper macro based on a designated range
> initializer. Patch 6 builds on it to add the PWM channels.
>
> The PWM interface was requested in [1]. Patch 1 and the fan reporting
> fixes (patches 3 and 4) were picked from Vladyslav Karpenko's series
> [2][3], with commit messages and documentation reworked. The rest is
> new in this series.
>
> Reported-by: Gabriele <rocchiagabriele@proton.me>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221347 [1]
> Link: 
> https://msgid.link/20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com 
> [2]
> Link: 
> https://msgid.link/20261212-fix-lenovo-wmi-other-zero-valued-attr-v2-1-ff2ea7bdb8ab@gmail.com 
> [3]
> Signed-off-by: Rong Zhang <i@rong.moe>
> ---
> Rong Zhang (3):
>       platform/x86: lenovo-wmi-other: Reject bogus RPM constraint
>       platform/x86: lenovo-wmi-other: Repeat HWMON channels with 
> designated initializer
>       platform/x86: lenovo-wmi-other: Simulate HWMON PWM channels
>
> Vladyslav Karpenko (3):
>       platform/x86: lenovo-wmi-other: Don't hide zero-valued attributes
>       platform/x86: lenovo-wmi-other: Return -EIO on invalid fan RPM
>       platform/x86: lenovo-wmi-other: Expose fan sensors without Fan Test Data
>
>  Documentation/wmi/devices/lenovo-wmi-other.rst |  18 ++
>  drivers/platform/x86/lenovo/wmi-other.c        | 340 ++++++++++++++++++++-----
>  2 files changed, 297 insertions(+), 61 deletions(-)
> ---
> base-commit: 98cb5733b2254ada642ae2f42d83d790c9625018
> change-id: afe665eb-lwmi-fan-pwm-b8b14099b062
>
The patches make for painful reading as I wish we could just fix these in FW and not have to go through these contortions. But I can see why they're needed right now as I don't have any levers to pull on.

It looks like you have dev_warn/dev_info in useful places, so if a future platform that uses this driver gets added to the Linux program we have something to trigger off. Being able to identify the issue during the enablement phase would be helpful (I live in optimism). As I don't have hardware can you confirm that?

Code looked good to me. Shame the FW implementation is all over the place.

For the series:
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark
