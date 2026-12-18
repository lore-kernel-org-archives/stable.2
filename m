Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602442;
	b=zOZsG/h9B2Q1+/crV4XJRO5r/8pRCubk2edDXm8VcBttCNjjaHSxyBRQyn8gnyPDxLPE
	 1eHX8Xmr0fNA+gAfWzWJMMzl8Y92GSSdekzvNySGOIOCKb7dru9zuhrQTRB+V5nVL6n3U
	 3BqQBnTd1cxR7NEkYfUj/ImJkagbhSMxEzZCWVevUhYydK4KcxNG31Lr9Sv3Mc7Ro61lT
	 pC8O2VERJQE87vV3hO3XvcvlR/956LyctXor0jtwyH3ogXiSwRLvvxN7qq8lWxG2aGVWa
	 dHEfKKmUjwuoemR3TxFlWt7h/289DVyOp0ItNFnfeU2I9O3hw3iR6Zp8Tld6iN8z/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kc4JxA4oLV2cD3I8qO/oFdhUmfplw+Qj25xSsg4iPpI=;
	b=f11lDCvHJu4o54bJHL45wnXABZ3MPiKnagVKrqQwdVOtIw5FC8CJB/a+HPaY0DrPmhtd
	 NTAvN5hwKGiWysbXw21l5OyfQtzHPmK29hpanqbFq8sas/UoBw6ho8okEc39toBFEB6jd
	 zXzvyh81yym4fgZGmaNxCpoF37eQpAeHejrbH/8uqJQT7qcJw+ola66P7HmjzlR5JQoq3
	 r/2UHAf03dhFQB3yuofm76FDWjaLGZesMVIz23+achKl7+cWuqqZKMRPdPL1ajp1oKc42
	 VMYpxEsYYf6ZJCxp20s0VMCTCciA1w0E4Urv+31PjoYuSdMBxFxkQ7hlQACgdK85wXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=crgXRfSw;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A8A606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=crgXRfSw
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so2672174eec.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602441; x=1798207241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc4JxA4oLV2cD3I8qO/oFdhUmfplw+Qj25xSsg4iPpI=;
        b=crgXRfSw3695h49/HEBX4oiwo9fXvQGEZNiG80xudV3bwm5d1EIO8aCLxsyFJW6FAz
         zQTy13f/Ir7tKnshSjHNLiJL+2E+WVDr3H6idAtgtIS5cFOybUpbB2udmvtauJH6NO41
         Mf9j4zoWuL0dIH2nCgejeMlMlKb8IgLi+0qpoirkimQSMjwS2x080P8fE0dvrLOJikos
         PuQ5yP4pfromBzi8gaMj6nn3hjWuoXtnZ3PYmOEUVsMtJq//CkHdrjXnTSa354SnjLvu
         93/pU6vDE8UNTbZeCNjmcCnqU33VVh7s0ZUyH8MUSQ+kg4tFu8TNTzYwpTlyvSvlM8ni
         EhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602441; x=1798207241;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kc4JxA4oLV2cD3I8qO/oFdhUmfplw+Qj25xSsg4iPpI=;
        b=sVzTTauJc+YhJM3mHos7KqsR8k9BgECE2uVptRgffETwfNffXwhJw6jK94AImOSsdY
         bdQj+JanuQ7OlhCTax6OgHga5YJbghMQ3HZnwrrTNswpUM7s3n4IncuBt9mA6M4mIgtt
         J6fx6+to9ZXmQr9WqjHF9N6QRWigcETjZFHg1z9nmGl3jm6ZsIt7SHFspRUB0fsmVMpO
         sCIMjUi7yzwr7RHwGhHmZW6hBmlF3kZ1ko3g2QjSVhV7mN0jL5mznsACDarZoswGdYmc
         kF7TDjJj9kSFVLDd3TEOVUU/T+PyoJdwU0cOQ3PYFbSxHUgXCxT+Oymssp8Fijih6htM
         6Y0g==
X-Forwarded-Encrypted: i=1; AL+hErH3ptJWMYuf1NCoqYm0R1LX2wSxR4o16SYcNV+9YpVqQRmjtyNF+ziyBaWHun9efe85KB2qbgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1RXcRTlDHVLYio3RFKHTyRdbJcroyF0ThjlfjFKT28f5irRtA
	0spVuyjQ7zJ25bi2D0UXU96i20I0wk49dYlg6Wm1Ps7oBOc20smJ+ucAed8XdVlX378=
X-Gm-Gg: AZFdTZfRnIMugaaf03gzlRRy058zkgWDYfODM+aPDZTTqXqyrtMAlwqKcL4i4wQ7Zqy
	rruS/FMOCFl2a92On8dE3tZ/e9Q+a20bLnXSs7X9gD4gJXXA+x2a5CsPOKzPrtUpiOdDbTMZ4ds
	AbwgFmB7/zWvCGdjv2UehjpvW9QCR1nPrEC8raAbd4SugVF4uJyfX0nqLW8zOFY2nyG2kVtccT0
	gsi6WGssCgUScMOLF7YHvAJlvGBLg2d4eKq9XYkWwgMAh9hA/CFAIuu8khbZuXqUQcPAYcE/Q4U
	WQ94Zu/vw5i0g76uF8yVi64KgdnKJlV4jMf7LzsK93nEeXa3Yxt05GG9IDJ9ntsFxUw5rscWFt+
	Jc/U7sqtAqrCFxdJ5vf5yvNrEeD7L/JoFa5loDYeCB/OZQeO1vDkQYYNAk8wN7p8kH62XIrwFAz
	7Qj73NvyfpTHxvT28fOXpzZGipNe2Dm5vinkN6gWrfHPJAXDvOC+vuI0VtQ2YHIg4MtA/9jWFG/
	30etgmWmrEcUBhINc+ZIlXoj0x1qtdCCpyQNVgwi79X3P4esavwkn8ZjBEHo35Qj2RdvJppmS3V
	p3aH2gFgOrsSrRYEiqKkTFJcsJOHIEwpjVBqzL7p9qfDUEwCGFey9VNtOny+1CblwYzNDqvW079
	QTzjge1cwjenTkwhlZTIaffIvx/prmEfYAwfzKk94WCr/769610/gPwonFT4So+7iBuZCrQ==
X-Received: by 2002:a05:7300:3251:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a725c77bemr6635341eec.12.1797602440967;
        Fri, 18 Dec 2026 06:00:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm32736740eec.9.2026.12.18.06.00.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:00:40 -0800 (PST)
Message-ID: <50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk>
Date: Fri, 18 Dec 2026 07:00:39 -0700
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
To: tom.leiming@gmail.com
Cc: linux-block@vger.kernel.org, csander@purestorage.com, josef@bacik.io,
 shao.mingyin@zte.com.cn, stable@vger.kernel.org
References: <cover.1797567835.git.tom.leiming@gmail.com>
 <6b5da8e27f2e737065e4ae34b73ba06fe128d0a5.1797567835.git.tom.leiming@gmail.com>
Subject: Re: [PATCH 3/6] ublk: let the cancel helpers take a drained flag
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <6b5da8e27f2e737065e4ae34b73ba06fe128d0a5.1797567835.git.tom.leiming@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> @@ -2887,9 +2887,14 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
>  	 * then this uring_cmd is canceled next time, or it will be done in
>  	 * task work function ublk_dispatch_req() because io_uring guarantees
>  	 * that ublk_dispatch_req() is always called
> +	 *
> +	 * @drained: no request was in flight when ->canceling got set, so no
> +	 * such task work exists, and a request seen started here is heading
> +	 * to __ublk_abort_rq() or waits for a post-flush. Don't skip its
> +	 * command.
>  	 */
>  	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
> -	if (req && blk_mq_request_started(req) && req->tag == tag)
> +	if (!drained && req && blk_mq_request_started(req) && req->tag == tag)
>  		return;

The flush data request which waits for its post-flush is skipped here
for ublk_uring_cmd_cancel_fn() as well, and that caller can't pass
'drained'. Killing ublk server while emulated FUA writes are running
hangs for good, with or without this series:

  kublk add -t loop -q 2 -d 16 -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=fua --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=30 &
  sleep 1.5
  kill -9 <pid of the kublk server>

The device stays LIVE, the main thread of the server is a zombie and
one thread keeps running in the io_uring cancel. It hit in the first
round here, on for-7.5/block and with the whole series applied. With
the series, debugfs shows for hctx0:

  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=complete, .tag=0}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=in_flight, .tag=1}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=in_flight, .tag=2}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=in_flight, .tag=3}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=in_flight, .tag=4}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=complete, .tag=12}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=complete, .tag=13}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=complete, .tag=14}

Tags 0 and 12-14 are writes which ublk has ended and which wait for
the post-flush. The server has fetched these tags again, so their
commands are active, the requests are started and req->tag == tag:
->cancel_fn() skips them each time io_uring retries. Tags 1-4 are
owned by the dead server and are only aborted from ublk_ch_release(),
which needs all commands to be done first. And blk_kick_flush()
doesn't issue the post-flush while flush data requests are in flight
(fq->flush_data_in_flight), and nothing completes any more to kick
it. So nothing gets out of this.

No task work can be queued for a request which ublk has ended, and
after patch 2 such a request is MQ_RQ_COMPLETE, so the check can be
narrowed to the requests in flight:

 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (!drained && req && blk_mq_request_started(req) && req->tag == tag)
+	if (!drained && req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT &&
+	    req->tag == tag)
 		return;

With that on top of the series, the above gets to QUIESCED and is
recovered by a new server in 12 of 12 rounds (6 with -r 1, 6 with
-r 1 -i 1), and the ublk selftests still pass. 'drained' is still
needed for the request on its way from ublk_prep_req() to
__ublk_abort_rq(), which is in flight when the single scan meets it.

The skip came with f40139fde527 ("ublk: fix race between
io_uring_cmd_complete_in_task and ublk_cancel_cmd"), so this isn't
caused by the series. But it is the third path which waits for the
wrong requests, and test_recover_06 could cover it with a third mode
which kills the server.


-- 
Jens Axboe

