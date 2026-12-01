Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122158;
	b=0uCQl88sfupcqiS6cp+lR5q6z0oDp3lG6qfyhqJrt1+3FcFs96qDM+u3KZWSjFUFSM+j
	 67DKkFm/dZLqnImWpXXsPKsEDFJYYTVal456+3dVUEYcxg66yYPlxWFKPBiTFsp8vS1I1
	 Ejgod2Kae1VvKs1WJiCpv1YkCZ9Zxvd/DWSuy0V3TUhKfXh8FwytYKl7WETxUSkvd+5d/
	 Y1nY89rzBEe7OitkI3HG1ZHhFT7pVS4n9lpwH/ZP9DEC58t3L0VDkBoSnCCYH2K9l4UcL
	 A8RMcYp2xJ6tPduH6zINXEZArr25qZJmmXAgfI0ZoeKWnJuas1u+PMkBFSsfK/qdHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sf1tG74bGYBEsZveviYvmaqSxSbnQyhRyYm4YMGtoH0=;
	b=Mn3ei7rwQjI5EgNzyuFEJKGyC7A+1bYU8fAzgPm5MHLBKiGlGTPjzC5nRPh8KiVhdox5
	 DjGscHjPFNa7iKsOoQQXrykh63pGmVS91/yyCovT+kbKEj5NQbFfo+0P7hm3atXLzuTcA
	 W/r9P6/rao29KG5A6a07DYRjy1hMbnt3qZeICSSjEib1QLmZINgVAB0nS1ISqwJM55+/I
	 /PwpsQQufTCwIQugS9vytRZ+BLboc4+yybq9/dYFF8lDjxwwm/XQeoFRtaHG4ixYNqCBa
	 4u2BAmICgfgBkkqGJBtGKqMllXkVzHZqCOCckmojL2FCZVnOTlL7tHe6DKv0sBwFP4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOatp+u9;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70616606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70616606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOatp+u9
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so13278337eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122158; x=1796726958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sf1tG74bGYBEsZveviYvmaqSxSbnQyhRyYm4YMGtoH0=;
        b=TOatp+u9wj01I0ZUx7RvQiUC6UL2RKjYHYCqpR1FZA43yFBFLtuYqDxG/mpQWNyL/R
         z2uljEwkeS7mIIqJbUNufJrIGz1UggP6uc/WBRsSWKXd2gc0lGMZk2MAE2KMLXaFn50X
         LqM4m+uPtrQmh4IU8bKiOhGuJn3M1q2tzJTvFk4By0XgVaoWytZ78H/7VAI5NmXWSQfA
         AWC5LA0Ise9fzpPBHlkOKBMv7ystjA/cjxOxRR2YigGicrJiKdj7vthcztn+sX4in2N6
         drAay59lZt6J3BseKxtpJD8KYqClIGynnxXpThm7/WJp5lJsAOa3NXEHPaGnkQCqkMcz
         n5GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122158; x=1796726958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sf1tG74bGYBEsZveviYvmaqSxSbnQyhRyYm4YMGtoH0=;
        b=xb+EPwrGXiElApRCQZQcU9aRzXdV+VYvt91JHk7j+5J01LqofnluB4GSSY4/Qnb53r
         tPIrNVHu9TDSKQCD2L/QYZKZJB4WjBKc4MG1Xrx3kR7fva8SZTgFWKiImJoxmlt9ULGX
         5tyq/0MVT9Le2gJJrKY1J/7DfdBWsunsQHeQkSOwlLndZpvgqaE5Q/Hl3lA41UxHuNdt
         kuKIgrGNX7EsbxGG61kYllAL8uiB9gL9qoI9VrYrTBbzmg//UuICMcQPznHUHgHt68Ij
         Z6blBNqnxUOyrKwat00hXdsRUetbJFLueqtZn9SK+Y6lnX8hLHoWFEr9XT217ZaUp5XO
         /RWg==
X-Forwarded-Encrypted: i=1; AL+hErEwj6foCck7G4LjdsLutMS308LW5wYPdV9i2JS5gyFxcp1thCKdDmWmoHwOadDqNVbqN2cSCIZLMJmBMdBs@vger.kernel.org
X-Gm-Message-State: APuU4Z9A5qwvyT59fSaJ1IGOhBT2lWssPYwAz7ZOGprSRFO7VI1o/9w4
	8qLP7QkKb8GEsgrlsL9AUOALN+vxBkuqr+D35Z7QWZwMRATD16G0FXU=
X-Gm-Gg: AZFdTZfu5A6eH8A/Ua7zkWggbWE9pV2txRzxtiOIdD+zb4cB9oZAZwTvVczLTyNV+yE
	xSHmJsUqbrmqVaYT5+faybXYM+PU8kOikwD2YRJn8UMeo/ihLTnh/qrAgJyi10rKzFRTLD3mZ/7
	N9Q0C9l8+4ERyVs1hvVbZ9F44k8APD6mDtn01vh3X4PoNNA2ieQnnfwqBzq2hYp+NvtC7dg0Bar
	nKP+Q2F8211sokP8F+OeEiW7PFEeIS71xDupe6dHYl8aidjId/ZQUNzzWSQ97VbPvZvslsw12oU
	lqib8UhvZiD8N+gEn7kGF8reDW930Ih/ehQ9wk0R7tzE2VUtqkpgdXuQwC08D7GmO3WGOtm2pHy
	xLYi9l+57AhzyglgtQb24wCqazyqWsNqhdpQYkPDNk/nSFOAMbHjo8DvBp5X0NGW8JaSPlWwIMp
	qTg/A/d6i5Qcp/WGMka6mIZvD4XN+M5dIZ4JD3H4AOYmafPXIhbiO37i60qNyKvlOE2pL17ZxIo
	ZE2Y+ucdaEu1YtDsTsldGWA0vp0N2XaSYgvMHmPwv3QrqQ/YsDV9fImDli09RCgSiyD7geemFKD
	zeCxCZsKoN1gZkk/5XgX
X-Received: by 2002:a05:7300:f789:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-386abe835b7mr30126252eec.8.1796122157364;
        Tue, 01 Dec 2026 02:49:17 -0800 (PST)
Received: from localhost ([2a09:bac1:3680:40::243:9e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm74962060eec.9.2026.12.01.02.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:49:17 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	quic_bkumar@quicinc.com,
	quic_chennak@quicinc.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH 1/2] misc: fastrpc: query the dsp capabilities during probe time
Date: Tue,  1 Dec 2026 16:18:37 +0530
Message-ID: <20261201104847.46613-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127-master-v1-1-f998ec22497b@oss.qualcomm.com>
References: <20261127-master-v1-1-f998ec22497b@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Nov 27, 2026 at 03:26:38PM +0530, Anandu Krishnan E wrote:
> 	/*
> 	 * Linked into cctx->users so fastrpc_rpmsg_remove() can abort us
> 	 * via fastrpc_notify_users() instead of waiting out the timeout.
> 	 */

I think this abort path currently deadlocks, and that the series makes
an existing bug much easier to reach rather than introducing one.

The work links fl onto cctx->users and then calls
fastrpc_get_info_from_dsp(), which goes through
fastrpc_internal_invoke() -> fastrpc_context_alloc(), and that puts a
ctx on fl->pending. So for as long as the query is outstanding, the
throwaway fl is on cctx->users with a non-empty fl->pending. That is
exactly the state fastrpc_notify_users() walks, and on this base it
does:

  fastrpc_notify_users():            spin_lock(&user->lock);
  fastrpc_context_schedule_put_work(): spin_lock(&ctx->fl->lock);

with ctx->fl == user, since fastrpc_context_alloc() sets ctx->fl to the
same fl it links the ctx onto. Same spinlock twice on one CPU, and
fastrpc_rpmsg_remove() is holding cctx->lock with interrupts masked
while it does this, so it is a hard lockup rather than a stall.

Vinayak's "misc: fastrpc: make put_work scheduling lock-free" fixes
that lock, and I think this series needs it underneath rather than
alongside: both are based on a9c48428cbd8 and neither mentions the
other. That patch now carries Ekansh's Reviewed-by and a Tested-by
from Shawn Guo, who hit the same deadlock on Nord and reports it
firing on every remoteproc stop of a DSP with an active fastrpc user,
so none of this is theoretical.

Worth noting how much this series changes the exposure. Today you need a
userspace process with an invocation in flight at unbind time. With
this series the driver itself has an invocation in flight on every
probe, for up to the full timeout, and the mechanism it deliberately
relies on to be aborted is the one that hangs. An unbind shortly after
bind would hit it.

There is a third change in this area now, too: Shawn Guo's "misc:
fastrpc: Keep compute-cb devices across channel removal", posted today,
reworks fastrpc_cb_devices_create() and fastrpc_cb_devices_destroy()
and adjusts both fastrpc_rpmsg_probe() and fastrpc_rpmsg_remove() --
the same two functions this series restructures, with overlapping
hunks. Together with the put_work fix that makes three changes in
flight against the same teardown path. It seemed better to say so than
to let it turn up as a conflict.

Second, a behaviour change I did not see mentioned. Before this patch
fastrpc_rpmsg_probe() called fastrpc_device_register() itself, from the
domain switch, so the device nodes existed by the time probe()
returned. Now probe() queues the work and returns, and the nodes appear
only after the query finishes. fastrpc_get_info_from_dsp() is a kernel invoke, so
fastrpc_wait_for_response() uses wait_for_completion_timeout(&ctx->work,
10 * HZ): on a DSP that never answers, /dev/fastrpc-* shows up ten
seconds after the device is bound. Anything that binds and then opens
the node, a udev rule or an init script, now races where it did not
before. If that is an acceptable trade it would be good to have it in
the commit message, since it is the kind of thing that gets bisected to
later.

It also looks avoidable for most domains. fastrpc_register_devices()
only consults the queried attributes for ADSP_DOMAIN_ID; for MDSP,
SDSP, CDSP and GDSP the result does not affect which nodes are created,
yet all of them now wait for it. Queueing the query only for ADSP, and
leaving the other domains registering inline as they do today, would
keep the new asynchrony confined to the domain that actually needs it.

Which leads to a question rather than a comment. The capability is
already queried lazily and cached in cctx->dsp_attributes behind
cctx->valid_attributes on the FASTRPC_IOCTL_GET_DSP_INFO path, so the
only reason to ask at probe time is to decide the ADSP node. Does
compute-capability vary by firmware image at runtime, or only by SoC?
If it only varies by SoC, soc_data already carries that sort of
per-platform difference and would settle it without the workqueue, the
throwaway user and session, the cancel_work_sync() dance, or the new
cctx->rpdev re-checks in fastrpc_device_open() -- 264 added lines to
learn one bit. If it really is per-image then that does not work and
the query is needed, but it seemed worth asking, and it is close to the
question already raised on 2/2 about dropping the domain_id handling.

Two small things:

checkpatch --strict has one complaint on 1/2:

  CHECK: Alignment should match open parenthesis
  +	data->cap_wq = alloc_ordered_workqueue("fastrpc_cap_wq_%s",
  +						WQ_HIGHPRI, domain);

And, pre-existing rather than yours, but in a function you are
restructuring anyway: fastrpc_device_open() publishes fl on cctx->users
and drops cctx->lock before kref_init(&fl->refcount) runs, so fl is
briefly reachable from the list with a refcount of zero. Nothing takes
a reference off that list today, so it is latent, but moving the
kref_init() above the list_add_tail() would cost nothing.

On the mechanical side, on linux-next next-20261127:

  git apply --check     clean, 1/2 then 2/2 in order
  make W=1 fastrpc.o    0 warnings
  sparse 0.6.4 C=1      only the two pre-existing of_device_id
                        warnings, unchanged
  checkpatch --strict   1/2: 0 errors, 0 warnings, 1 check (above)
                        2/2: clean

I have no Qualcomm hardware, so none of this was run; it is all reading
the code and building it. I may well have the firmware-versus-SoC
question backwards, in which case most of the above falls away.

Thanks,
Murali Krishna
