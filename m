Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627798;
	b=hp5Jp0Az8YLF4WtApVB7CNX9gWewISMYXOo1ZcQc2/F0rIdeizDTQY5j8EGlp5Y/sHgL
	 jwzyK/jnz5/8mkjml5hhg4rpJJX21AipPBk7LZ2LivgohLm1D8KZtr02SxuTGcUtUDXIS
	 wX36cMgLumRn61SJ6ZUhP2TXPy+4peUoTqE7g4BxHrEaWLc5jSoUvugFFrWstBqUxeWYb
	 8zeEBd2WJMbnu3f+I/PffMhMi7cPrNzI9NOcC8E97q8vT1MM0fLaCYEo/KeMiE8K+CBSP
	 IgLxFitPsuBU4OxhEbKf6gfbJ2UnTTG4+HRnpEeZqehSdhVogFwZqdXi33t0lneTfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JCpTjsQjrRafDw2m72KPu8KqyHt0urNRY2yut8YdzQo=;
	b=DENVCFzSKyRYkdS4HXQVNoXbOW6THkOKOwjeK9NqM0rltbxpdMwxb+2Ijg4AOfz853qJ
	 1wT9XtgCcRHPapIqMbwHLJbAJ6UEgLKbeGik2Dbj3PPgUClFFPTmIana8EzMoTMoKMGYF
	 mQwFOxrEVI1/olYSx3kSjdm+dCMNKVj1zc8Ja9o5gwAt1lu1FN9raxhUaWgC91ILIZo9G
	 MzGVg3wHDvFKfYiRxdZ7WmwsjdHqYpU1n/ObfWwwZ6qN0owr4SimvOnbkyAzOuBBBtap4
	 FrcPiiFpPJIUZ+zAArSeqnK3npEw+F3FzMDYL3ZdGN+d8HrCr3YIU8PRharsLKOiPsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS3rhLcW;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62934606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62934606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS3rhLcW
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6de557d8b86so2747462a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627797; x=1799232597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCpTjsQjrRafDw2m72KPu8KqyHt0urNRY2yut8YdzQo=;
        b=oS3rhLcW9zbcJH86O5LdQyQaRaeP1cJgF6CpW9u7yee+sFgGuskjYrxjlVjonDxN46
         uQq6+80udlGSCXcVwpp3DaHE2jQ7STg7FQG6K7oGaQHhjEMgUyEOw0G43LXqdk4hDk3n
         GQWcr5gqOfgYRxD5C9RZypwJlyjPx35jUDejFWq4KADK3TqitHRWYyFF+m7P+2pMy3zn
         IT6KTHElFFrGiE3fSCjo19p1Ld8D378l5EdfJ/Z1jMThHKOCSTGtfDxvS3GR+7Dc60xd
         I3OtMRaODfOnT8MKjbpdbXbCxZRX0O/91d/dViY2oLxTBvc1GjSC6GaumZ0TpS5eL7Uw
         2Myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627797; x=1799232597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JCpTjsQjrRafDw2m72KPu8KqyHt0urNRY2yut8YdzQo=;
        b=JkNtsYv1FqlRARjJ43UhCmmml5VYEbs5i0TLQ3gJcSqL1j9y9w/ZiwWR/1zSP0z4mw
         2C6asVHdbpL8gBz3fDrOE+RJHRlJmdRZcts6HceP0fyLpGwKZlBU36vjXhv5RMlJfZci
         hu3taNe0UVvhgdnqfmwBmO5p96Hj8b//K6esoTn9hqE86YomvQEWBNtVDxE4dk7L+ZVE
         6qE7DqUuLWhDe6IR+uT4UPzfZp4Slt6pliBdPorj3htpSlkuWCev8XQzpIO3/fjtjWjb
         cXHnbOR0OyVqgwLvaRZmV/P40Dp0/hdSKDdnEWzyVO/L+6KxFr4fUAmyHFDizyaMbEOQ
         t2JA==
X-Forwarded-Encrypted: i=1; AL+hErHQak0QacBLX0yGBV4g4tZNJt20cO8XXfRO0B38YphLtpExIkWFan3l2FQtWsOL87X2m0NzO2MCfOisc5WV@vger.kernel.org
X-Gm-Message-State: AB4q+uHBzq9Oii/OlyHd+3RPgeC+de+FLI1in4g2P/SHRGVpFsbkZ4vc
	jsI9jnA/8c1YAzcgnnm/imIlgvnjtXSJFSKx+s6PEyOn22ylSLPCAm0A
X-Gm-Gg: AZFdTZeQiusfWSOU1tRR8iH6Bur6n82socovCigNk0KNwguRk66hoxP0OKNsx/lStLf
	1uXc4WCnZBiBxDDmhkkskVfAIS4sLk+s4Hv+9qPvFLrP6zvZn8oATtRcXkkYqds4hiETpdiUuNQ
	Lf/Rh+Tt7gRcpXT19l4C/PmGcP/06nxE0vxfPeqMri/GIbmFZuog1HOurOPZV7zWmqUxz+diyUg
	jzKaF+GCXbMTjdo3j268pffYFU3IM5Xnb3MAoPk8SyNdME5X1hSBTHsDzJNrk0TFf0yTpT3xhLo
	fwiOAPg53oMLhnSvnVFY1Za2ez0dJkFpF0yM8mDFfa47ArmZe2WBcmSYHPtmHHLqrjvpa9XODl2
	eeg2V/dFUzfWtnIOLauGPXY0AdUfWLaNauLmK1iTGMUGA+7VOybGl/HQYh/CgHA1yfZ8qMTpOvW
	q8dYszv7cHh6Uzb7kGBRHUxal53vywiKT3qn+KSyqSOuZwkxZPXa9wcutSYHoCw9lqHHuESf/cN
	1FUx5J0RT2hD518qHiZInBvEcwK9Rm8x0Smcb1aYAC3B3QeKSqBajrEvWnpFaSxl35owWMaj1mw
	eQvsKo5gnftw8kY8lUb7vvgFeE0axI1CwuwcYgpDQYBpAQLOQbqpKCS0KqfQm5BiYfxqrjLszlj
	btucAJA==
X-Received: by 2002:a05:6402:1ecf:b0:6d1:e364:414e with SMTP id 4fb4d7f45d1cf-6d2fcc61a03mr13016603a12.4.1798627796372;
        Wed, 30 Dec 2026 02:49:56 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8045622a12.7.2026.12.30.02.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:49:56 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 4/5] usb: typec: qcom-pmic-typec: pdphy: turn the PHY off with RX
Date: Wed, 30 Dec 2026 15:49:52 +0500
Message-ID: <20261230120000.61001-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <3f0e7651-7067-487c-b775-52a2423ac9e9@linaro.org>
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com> <20261228084245.50421-5-vladislav.poplavskiy2004@gmail.com> <3f0e7651-7067-487c-b775-52a2423ac9e9@linaro.org>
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

On 29/12/2026 12:52, Bryan O'Donoghue wrote:
> This is a change which is sneaking in under the radar. Capturing and
> acting on the result code of qcom_pmic_typec_pdphy_reset_off() is !=
> "turn the PHY off with RX"

I've left reset_off() unchanged in v6.

> This seems a bit suspicious to me but, I'll not comment further as I
> can't apply this to have a proper look.

pdphy_start() powers the PHY but leaves RX off. Enabling the PHY
there would start it before TCPM requests RX. The first
set_pd_rx(true) enables it and opens the frame filter.

I reproduced the failure on ec4bfec84a86. Patch 5/5 depended on
the separate CC debounce series. v6 includes both debounce patches
and drops my wakeup patch in favour of Rakesh's series.
