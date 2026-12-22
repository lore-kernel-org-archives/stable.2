Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926502;
	b=NFH4MOre5XVf9syN9aQf8h+ZQPrDEGg4do266x4Bem4LrQNdBRQagdX8sd2NmHRYvLL3
	 VExy955+1S7PLnQBbQ8lOSG2koMJi+XvqBi3k/9+AXufv+gof7bmgE9/UjWJEDpREnqKD
	 0CVinoQfW5xD2E4yjasOZG3mjUGZnr/Xepvzi9mbj7vrBO3ETxLJEd1RZYADDECnX7O3T
	 co/3UtgLjvRl8Wf0M7D136JIfhx3ZzrKpe24JTdvODXvVTFL43EFVSSCdhhoI9N7bZi09
	 jHM04/phkknVbYaSz+MvSlp1Bo18IiooNhaxYuqKsrQClzl5WMuIL6PeTIn1tcGlc6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926502;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZHe+7N0ZybdeXha7R0on6mGH8ksF6LksneLK7sHKvj0=;
	b=A52J3Yo7vZTHuvKZ9roLMOQGSVRuUYuVjL2sf4nCWGRtDgy2NOc4/dD2XfZMOgOK6OQe
	 uxsdQBKul0Knflsm1H6w2bDDQcxenDBV+nbvKS4mthJdar3uf9LHfhTXRVv61kpNVsbM4
	 D2fh5gZ+j6HDxsed+94OibtshKyA5oOZSjDvXkzYds5dKbNf446A+AemoKTRxl9uJMJ8N
	 w8XQCAVlY3kDUmOtBZYkw7c69aLmHlG9aMWqbmO82Z8a1xPlk6KvSfjZtlVkACpwivC9A
	 5pFwULFyI+N8tlkStYp0DYZ/vxEwNZQcrx7lQ7yJY6X3pmhZl+3hu1mtnTFWXeSZu9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Uc/Lpftl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75328606A333;
	Tue, 22 Dec 2026 08:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uc/Lpftl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D3B11F008B4;
	Tue, 22 Dec 2026 08:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797926502;
	bh=ZHe+7N0ZybdeXha7R0on6mGH8ksF6LksneLK7sHKvj0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uc/LpftlhSu2M/9YSipTIsZ7MU2mhJ9pgB/xvDmWJ9uo88hQP5Mo/vsj3xPSOmXcZ
	 9yPU4UvrGqtx7E9/aR1XH3L20DDReSSf1yDOy2v+/0FupClb5sNV/psQUKzjuls5bN
	 KBSsM7fr6patMW/ePsa8J3WJKMccV2mdywF4K2aI=
Date: Tue, 22 Dec 2026 08:49:06 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: JakeStone594 <bsnmyt594@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Chris Lew <christopher.lew@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: qmi_encdec: bound decoder reads by the
 remaining input
Message-ID: <2026122249-causal-retorted-0432@gregkh>
References: <20261221173015.381607-1-bsnmyt594@gmail.com>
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
In-Reply-To: <20261221173015.381607-1-bsnmyt594@gmail.com>

On Mon, Dec 21, 2026 at 07:30:15PM +0200, JakeStone594 wrote:
> qmi_decode() walks the receiving driver's element table and reads what
> the table and the lengths found in the message dictate. It does not
> check each read against how much of the message is left. The loop
> condition guarantees one byte. A pass of the loop may then read a
> three-byte TLV header, a one- or two-byte array length, the basic
> elements themselves (their count times elem_size bytes), or a struct or
> a string out of tlv_len bytes, where at the top level tlv_len comes
> from the message and is not compared with the input. A message that
> ends early can be read past its end, and what is found there is then
> copied into the decoded structure handed to the client driver.
> 
> Bound each read where it is made:
> 
>  - qmi_decode_basic_elem() takes the number of input bytes left and
>    returns -EFAULT if the read does not fit; all its callers pass it;
>  - a TLV header is only read when three bytes are left;
>  - a struct or a string is refused when its tlv_len exceeds the input
>    left, which also covers "tlv_len -= data_len_sz" wrapping when a TLV
>    is shorter than its own array length field;
>  - the characters of a string are bounded by tlv_len less its length
>    prefix;
>  - qmi_decode_message() refuses a buffer shorter than a QMI header.
>    qmi_handle_message() already drops such packets, so this only
>    protects other users of the exported function, of which the tree
>    has none.
> 
> The length of a top-level TLV is deliberately not compared with the
> input for basic elements. The existing code decodes messages whose TLV
> length does not match the element it carries, and this change keeps
> decoding every message that was decoded from within its buffer, with
> the same result. A message the old code read past is now refused, with
> one of the new rate-limited messages and the existing "failed to decode
> incoming message" line: a transaction waiting for it completes with the
> error, and a message meant for a handler is dropped without the handler
> being called. Some messages that already failed now fail with -EFAULT
> instead of another error code.
> 
> Qualcomm's downstream msm-4.14 kernel has carried similar bounds since
> 2023 ("soc: qcom: qmi_encdec: out of bound check for input buffer").
> 
> Kernels up to v6.19 need adjustments. Older kernels lack more of this
> file's history; in v6.17 to v6.19 it lacks exactly these three commits:
> 
>   commit 5a6d033c4905 ("soc: qcom: check QMI basic element error codes")
>   commit d9c83903be08 ("soc: qcom: fix QMI encoding/decoding for basic
>   elements")
>   commit fe099c387e06 ("soc: qcom: preserve CPU endianness for
>   QMI_DATA_LEN")
> 
> The first added the error checks after the basic-element reads, which
> the new -EFAULT return of qmi_decode_basic_elem() relies on; the other
> two rewrote lines that this patch changes or carries as context. The
> third also makes the encoder read a 32-bit length from the client's
> structure, so a kernel that takes these three also needs
> commit da994db94e60 ("remoteproc: sysmon: Correct subsys_name_len type
> in QMI request"), which changed sysmon's 8-bit length field to match.
> 
> Testing: on UML x86_64 with generic KASAN, a KUnit test that decodes a
> short message from an exact-size buffer reports a slab-out-of-bounds
> read in qmi_decode_basic_elem() without this change and passes with it.
> In userspace, the file was compiled unchanged, before and after this
> change, against stub headers and run on 21.9 million generated messages
> (well-formed, truncated, with a byte or a TLV length altered, with bytes
> removed or inserted, with an unknown TLV added, with TLVs duplicated or
> swapped, and random), each message and each destination placed against
> an inaccessible page. Where the old code succeeded without reading past
> the message (14.3 million) the new code returns the same value and the
> same decoded structure; where the old code returned an error (4.7
> million) or read past the message (2.9 million) the new code returns an
> error. The new code never faulted, and a build of it under
> AddressSanitizer, run on 4.9 million of these messages in exact-size
> buffers, reported nothing. The element tables were written for the test,
> not taken from in-tree drivers, and the host was little-endian.
> Compile-tested with W=1 on x86_64 and i386 (COMPILE_TEST), on arm64
> (defconfig) and on UML x86_64.
> 
> The problem was found with the help of an AI assistant (Anthropic's
> Claude), and Claude Mythos 5.1 and 5.2 wrote this patch, its
> description and the tests.
> 
> Fixes: 9b8a11e82615 ("soc: qcom: Introduce QMI encoder/decoder")
> Cc: stable@vger.kernel.org # see patch description, needs adjustments for <= 6.19
> Signed-off-by: JakeStone594 <bsnmyt594@gmail.com>
> ---

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
