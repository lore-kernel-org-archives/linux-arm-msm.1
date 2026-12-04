Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374698;
	b=QoCXGD0UfVGSjy2hf8Z4vg6Zrs3A3HPZbiB1kndquH4K1Nm0kTmWApZOBFrdjs5VL3RC
	 e2StigmyeE1uqv1AnTVdP0TJdnlE+qyOp7jFUNe9ZFmxQhdU1Nwgkh2atX07hUzrL86zz
	 o3zLZ9EC26ra4qXp32sEuHGJHpb18UeNLWduxuJ82yCZ1LwQDH2NX4cnfgZFR5R8egjnm
	 Hedy5isWXB/m+oYKlivuwMMhYUq8xfCx7LxDQt1XLMf/yd/4uz3JMhXgnmICVP8wFqwUg
	 nq33CCnrKQHwUJxnNTH5YgSdHAsACvw0haX5EAkxs7mbSn8hsxEn6s+jqiyn6XjcRGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LCe1L1faUZxFKtpK0iTqnW1/UEOLppZNMA7j0aWiyzQ=;
	b=vI+Hiay7zjaBHwCnkfLootvQUt0tbpjwfXOVTyJ9NWkcwKtRBeXUQgHjbk7zV0SpqeVv
	 qeg+6wl/s1lk29uAlUk0Od6ng1u+cLdsZK8Bh6e0Qjm7bihJTNghartOScQzvWpMfL80E
	 UrwmihNeVX+CtjAy5TclbHH/Xp/mgy9s4TUvezbUzyhRUYqQIr7v+1vALkwrkIsTpuWOK
	 /no4uzQo1t5/c9w0IG7A8gzTotxn+rYA2e+/TSqqXPIyPMXzp4K8Y9w3UlR0wxgAUYjpS
	 JK4v9ZkrjK3p5XGKHPVaxjipLRqpXkWgTDi2HDCUzJsZIoJVfQ5h879m2mA7AXB4maw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRHNRYMv;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B283606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 08:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B283606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRHNRYMv
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03920c477so7076465ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 00:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796374698; x=1796979498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCe1L1faUZxFKtpK0iTqnW1/UEOLppZNMA7j0aWiyzQ=;
        b=jRHNRYMvKQ0LTNKb6lXXQHG+vWb5NaDCa5zuBuoRie5wbolokkPwZhSjvDi7q3xthF
         eHIqzWfrK0kY/GNzivlsW++3PcBV+NYda3wFrHWukumtRK9gWwqUaskbM+cJPomSF7o5
         m8c0t93yRErN8xlpRmhnrSBJU3eb7nzz8CjmeTfyo49iI9tR78HA0i5x0tyZ9wixq/e+
         qMSOXytxQjGR9qxnUFmsoftO1fhg/il89xnDKYebrutSUNoHRi2kN569ASJ/QcRpUxRB
         GrmFGuFlL35vzK6+ZN5bKX8eX+2EFkJaUkk+x0zgGQFmeayfU7G3HZRe5xWSbCzDAUov
         CkZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374698; x=1796979498;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCe1L1faUZxFKtpK0iTqnW1/UEOLppZNMA7j0aWiyzQ=;
        b=1EhiIxXJJ2NSGSliTQYX70uPYVMkENszrgfZHgMvkXdOzSFUQUIU/K4t0EP8Szbgtk
         i4UUyVaZJ1l4omZ8Xrv0QB/OxYlCF/MpOFUHraYomfIVRd3VxonX607Yr7p9AjT54Vru
         hkAzrVHqOny486xPDdzC71paxRtNErpLDCjw2SSqfKifNbkApIKntdmRGtq54NpgMZIX
         yvY1+sU0i1koRQDEDo1PdfxwuS62yJLES8mJpeKi9EfkB15MsXNw0bzwt7DOu88RXfco
         prixViEVJifWuU1JJqk4pB93Go0JVAD4XdwgWQW/Lra8moWvPZH6Q/begUkwyf60vvZM
         4dkQ==
X-Forwarded-Encrypted: i=1; AL+hErHcE6kKCyYhlbrPhSqCB8aKCBxzcn5iXqmdsnxZ4/G5v1BEYYxd9cSmD3MUOPWTjOdWBz/oi8c832QyiB+0@vger.kernel.org
X-Gm-Message-State: APuU4Z9altOKoB5j/HOnfRM3NhKGCK1bJUlcRhb3iUaXefNxIJBCZ8WH
	1XLI1MPBqMcWB1upOSoREOhiqVnLU+XWOFIZskQ47a7XCTUn070qNF0=
X-Gm-Gg: AZFdTZejcNny0AjlVk5WZE0se4QI+PATj729KyluYfYHZ9gBdjn9GhmT/wqygAadcqW
	uiNLTKj8TyQyfi+wbRnRjF/xKBpIun3VRRMWwM2dcpLZEwd1c64r/hPfWo1TtqXolj0TYZQEvOj
	18LOwULk22gfcfz6FTCzTQS/63zagRdCcms7dt4la0k84Xny0etgR5UEUpRON3fy53fXbAJ8cl7
	JzaKlOxJUYeKBbl854UQXiAyM4zQqmSHMS4FHsY4rUVElHlZxlGVBXNM7Fcw3o1Qg2a949s1gzG
	z1gkbPxXEnUY1UQrUNNGNAfyYa4awTIzgMnfOVhBXxchklZqzmyTArClqrpdArYnsXnhsairGy4
	511BgxiQKGEW7uC7ooGyVJJTAioRocMtlMnxRaCk1kJnfV3OZHif0HT9Roero+XWkHYnIA3yZtc
	Y/OsRvJmToxScKfLzRyvMNhyo/yDAssltORRj4HiGb8DmB2779IGz/VNbu2a0js3luw2lkkeFkb
	WmzHbp51uwB5npqXOxxTwk+uts/R8e0xyMv4BFK/4wDLlDdl7S9llIvqYfzR7Rf4vam7mflf9pM
	c670IFWPTXP07Zj4lryx0L7VKeXL8nxelz7+wUguj4rPJrNL6Yt0vfHZn4GPkQ==
X-Received: by 2002:a17:90b:4c4d:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b5e067af58mr1074367a91.32.1796374697712;
        Fri, 04 Dec 2026 00:58:17 -0800 (PST)
Received: from [10.1.1.198] ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm8426300a91.6.2026.12.04.00.58.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:58:16 -0800 (PST)
Message-ID: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
Date: Fri, 4 Dec 2026 00:58:15 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Liviu Nicoara <lnicoara@thinkoid.org>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
References: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
 <20261202131230.26167-1-lnicoara@thinkoid.org>
Content-Language: en-US
From: Burke Cates <burke.cates@gmail.com>
In-Reply-To: <20261202131230.26167-1-lnicoara@thinkoid.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Wed, 2 Dec 2026 08:12:30 -0500, Liviu Nicoara wrote:
> When the external DP attach fails to enable ctrl_link (-16) during
> .atomic_enable() and the connector is then turned off, the unguarded
> msm_dp_ctrl_off_link() in msm_dp_display_unprepare() takes an EL1
> synchronous external abort and the machine resets seconds later:

Thanks for the report. That failure is in msm_dp_ctrl_on_link(), so
.atomic_enable() returns before power_on is set, and with the patch
msm_dp_display_unprepare() skips msm_dp_ctrl_off_link() in that case.
I expect it to cover your crash.

> From the disassembly of msm_dp_ctrl_off_link+0x4c, the faulting
> instruction (b9400020: ldr w0, [x1]) is the first REG_DP_MAINLINK_CTRL
> read inside msm_dp_ctrl_mainlink_disable(), before DP_SW_RESET is
> reached.

That answers the question my notes left open: the A16 resets without
a log, so I could not tell which access faults. The commit message
only mentions the write to REG_DP_MAINLINK_CTRL; if a v2 is wanted,
I will say there that the read already faults.

> I have not rebuilt with Burke's patch yet, so no Tested-by, just
> confirming the regression is live on mainline X1E80100.

A Tested-by would help if you find the time.

One update to my earlier reply: Gianfranco Mariotti's v3, posted on
2026-12-02, now covers this path too. Its 08/11 adds dp->prepared and
returns early from msm_dp_display_unprepare() when the link was never
prepared:
https://lore.kernel.org/all/20261202234640.9379-9-gianfranco.mariotti94@gmail.com/

That patch is part of an 11-patch series based on msm-next, and
sashiko-bot raised an open eDP PHY question on it, so for -rc I
think the small fix is the safer choice; 08/11 would then need a
trivial rebase. The patch still applies to current mainline and
drm-fixes.

An AI coding assistant helped check the trees and draft this reply.

Thanks,
Burke
