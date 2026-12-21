Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881463;
	b=uRIqMft/w0YGmKKHsNYY9WkwF23YeqmymQ59gjFHg6CKSVKEONEIFyEe1EP7Egx4d2Sm
	 v4PX4U3L5JYDrbLyC1DvVirItLX/NFPTwlHMisK4Ho8n1onLH4wtcaszvp0uTMrq1vL7E
	 Q6v1OnO0+EkdI7cYaNpaC67hsUX7pu1fWGvBIy7MQk7E+G84j7rrQMFASFJ22UXhrFi1A
	 6Xm1/rEwbtFswWVqHvxvE9Gi0XekKEXkWGzyNvdimsXT292JXD/GGrUQsVICUzXw+6t5u
	 MtQtPaclMP02YQ/s+Ka9eb4pLMjDdCnz0XYPTl5lp3BtFaoQOBOUq+O0JqYxeyJurtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
	b=nHOV4vA5tvsZtnWSCJrjqobyoYMO4UNL4uYidngqa8zpi1hAc9KXvmbP6czdFuMW/j8r
	 t/cGoyjg/NyZdJV9kBBbX1leY0EU6USPGP+Stjo0n3iYm78vD22/Q+P5IBGZCNeMqjIT0
	 dSz3/inejjlB7Dy+7MQb3VBbhlY3jQxP3Jxm/ZEMEyS9/NpJglgu9GWs03qIM8Kb0Wyih
	 fWp8LTAorafXPQFLlGeNQGFTugqCZYHr5ixT5XGIVkQ5tp5RZsT47VEx7eFibK2SZqgnm
	 l975ewU2XUROofB6w1i638BDxtmQcKHN0G8zKwRr/yeURai78yA5Z4ev3LtJAnxg0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O9sUDbBy;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E624606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E624606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O9sUDbBy
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38acbc73b74so537001eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797881462; x=1798486262; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
        b=O9sUDbByPRtvUMTY50XVjeVB9ISuNyc3bGlwiredFlvog+Xt0MM4EgxN3zyqkDKRBi
         ILIDfTPXmkuZVn44Wwiun5RxfkIkthMb+9XA9PS0L4ByprYtPyLFjpd/A/q1310lAWqj
         Bsyk1jJ1vZfUH7pY+69poge9oD6Y5eUXCObMw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881462; x=1798486262;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
        b=QbPsPeWlB+32v0sW9SMQS9JhxMFdzL+A2RKMpvQCuPHKwTA7GJJxmjM29DniKBEPrf
         aJmCgbsJQSsqJ92DVgIAoZV2pjx4HOsSy5Y1myyDsrrWJXB335J5Ii5goFTuf0sRtjPJ
         XL5/GtgiIArnKCL5MZF1fvrhZ5z5tW6V6V4/cvJ/j1pQrs7rgpMx5EqpQScjbrh5aiX3
         /2iIfLAT60J6V+hc3UjCq7MdPjzn/KxAfiIC7kdTndJQou4XotVlgZ72fXZrnxYtBESx
         IDfeaz59P0AsqMc2x81cCL56NZMNhqKWeOsEqzh3mRGvQQLJO/PzhSsWdXQaensLEvsm
         nDJA==
X-Forwarded-Encrypted: i=1; AL+hErHi24cfvmMQwsafptC9cHy/OYyrMK9qIfWU/JZrZfv+n1BS+LrjRIJs1kxNmNoBY3pJcpWy2ppwcbM80qMo@vger.kernel.org
X-Gm-Message-State: AB4q+uHK8GDpiHRJJ1SlXJyFil2t4n6+MxGsR+JsXyWCpaL2ch/p4nr0
	nNMvm49gL/el/S4wuXXqRZ0myhXW0G9fdvxqPeZgXZhbuuX/hIFMXZ2mnyBWtXkYFQ==
X-Gm-Gg: AZFdTZdtYaApyhvZtada+IBFJqQSaF+IpNwoTnfkOgUrmdevZSYuxLiG3Fe4+kYdx9k
	MECa55HPhzOuRDKVe1zwI4r7JD862+I/22D+ic3diaLGqHxCbNSCxzDQ+xFJUg3SX+Dhf34IdW6
	T1HU0d/QhNeMDgKqjLLE7PHPlN5Rc9tz697yjbpP8ugZaW8YhFo7q9Y2N7G6w5V36wYY4fnJyZG
	bnD4Fri/GFZXLW5COSMwDrXcd6Qt8OemsORa7KerfXbHbyrXXHpx8fI2Q20c5bRVCnaTkfIVzXp
	KLhmvrXPFmy7UcJHgFd4SHWAwSFHYx+WkuSJFXfpKiliHu9PSmC4O7+1hePmz5Wyc7vg9wI6ayK
	9cFfl0cy/eMwbb3Pmb1EoCw1xwZFh7WHcSoZ3IDGlE6c6DXTIWrOQnmkhrTRrnjC9KaZi2wLqsX
	G64F0ub1a9aUx4X4cftV9kajqkRQID81KlfN6WvNautqn/PKfrCacCJDzU+8Vp0dKDo3lwpgfHF
	AUDZMGShH9ZVYca6FqBkUTtxWauECTypZvL+3cNxOBDhv5GyQbCgBjgYzLm1R1jPwMCpbBfA0S1
	CAcLdGy79r48I+a+EFqtYDww5HAegITvdiqDK3U95mqF9EYl+FG1CHiQVfRKamZ8RERx77vm810
	cw/7ZqqoEaEnpj2Y=
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr861192c88.9.1797881462077;
        Mon, 21 Dec 2026 11:31:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:9164:bb6f:9ecf:a6e8])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c153320c87sm27503013c88.0.2026.12.21.11.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:31:01 -0800 (PST)
Date: Mon, 21 Dec 2026 11:30:59 -0800
From: Brian Norris <briannorris@chromium.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: broonie@kernel.org, linux-sound@vger.kernel.org,
	linux-pm@vger.kernel.org, srini@kernel.org,
	linux-arm-msm@vger.kernel.org, lgirdwood@gmail.com, perex@perex.cz,
	tiwai@suse.com, cy_huang@richtek.com, rafael@kernel.org,
	ulfh@kernel.org, dianders@chromium.org, M202572300@hust.edu.cn
Subject: Re: [PATCH v3 0/6] ASoC: codecs: Use cached regmaps in runtime PM
 callbacks
Message-ID: <ayl-c-TCgxZxN-qM@google.com>
References: <20261221033806.102-1-m202672221@hust.edu.cn>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221033806.102-1-m202672221@hust.edu.cn>

On Mon, Dec 21, 2026 at 11:38:00AM +0800, Quan Sun wrote:
> When a codec is unbound, devres detaches the regmap entry before it
> runs the cleanup action registered by devm_pm_runtime_enable(). That
> action can trigger runtime suspend. A call to dev_get_regmap() then
> returns NULL even though the regmap is still valid.
> 
> The three WSA drivers already keep the regmap in their private data.
> Patches 1-3 use it in both runtime PM callbacks. Patches 4-6 save the
> regmap at probe time for the Richtek drivers and use it the same way.

Series looks good to me.

Reviewed-by: Brian Norris <briannorris@chromium.org>
