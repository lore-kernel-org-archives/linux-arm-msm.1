Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516564;
	b=K01HIhvSh1TX12w90OGvRmXGzCFusLwTOGd76aOwqq2AY2QOMunUFldx6IKCILvaOSZU
	 7pMHG8im+3vdmObNikQhy9Hse5DsDoqaQ35ytJoyJlbj1IZlMnU1UKQVRJM1ZDTkEJHt/
	 FPQMQVyYusE3gqJ5xezh3lO7ZHf+U/9rmcE+GglzQUVABvtbiGzDZembsiFYTb2Rhmh34
	 sVddvIyRWgGfYVPMdtzEnTGZ3IFEfdPH3nyxUWLyhwg0vLxg0+CNC/A2Y6c4uBFSjqYRs
	 6FVIecgmIMI6axh8Eif3MAmI1SRFj2m7c2BkZfCTW+/VTkMUawsrt7cj9j3pNccbceA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RqkRjR7UOCTXDbjZtVGEi4bPL2fv2xeLPZRxfISmRJU=;
	b=Lw8gMmm96kWWtoItHbGRuFAX+fL3n2Ie2DojfeCoeCbvOPSMCECdLWZWckxwW/9A1Vcu
	 PNKhOnx538w6MEentxxwU0wmNJTBJR92hXaHjhpUT4wl4OUVh2OnKvQ3MnBpRPRtb2tRr
	 3cS1Qv0x7DkEHbfBXPDk7zs47vaOzmaXquKkXX6lItpi5sZy4jlwo5/3GoD6RGSIZl4Gu
	 19EwaBxLi2gBPZeyJkPmIGynG7ZGd34v3ELn0yRBRc3wt6wT39R+o9esUdbEGG/YMnW9W
	 32q1Qa6sslGhZXEdUfe3twCRT8FjPQfIBZx2tu/YFilgCsk4HYnuNYnQQ27auD59z+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8yNWKsv;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24441606A322
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 00:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24441606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8yNWKsv
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c08539c827so1784900e87.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 16:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796516562; x=1797121362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqkRjR7UOCTXDbjZtVGEi4bPL2fv2xeLPZRxfISmRJU=;
        b=n8yNWKsvefCSgylqGvr0v0GEhVD1MS1s44vvcMWAeKMPd29E4rVLqrAmxCgzjFQTXS
         0riW6I2s7tCtyfrUFuc2Be6kYkZyo/FCy18ySGxUs+nUS0tDIivEIsgwe4/AAR69FqUe
         cBCYzFInNq+vlDI4oS+0WHpDBi4CVTqXz5FzX92xJQKBYhCFN/DY9o/cO6aXi1JmjlHf
         NzePq+2NIGvMqAgFc6+VQSrSN+aFIS7V6wISTKwkkRGorJ3IuGuei/jOmzV7/N5C3Tpz
         oehWEgTfkMDIYV6mdKh9+vMZ5JSnpMcXyiYSJ0iHqvp79PZrkYnnuLIK1NMTg7VjIOu5
         ycLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796516562; x=1797121362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RqkRjR7UOCTXDbjZtVGEi4bPL2fv2xeLPZRxfISmRJU=;
        b=n9EbLjx8ka02p+nvr+VGCPmYP+PMcnENwnAjh4ggzi9ow5IzUW1iktntHV8KJMPrAR
         oB9dQOpWyMVqsNv6gWj2F+vN1H4xJqEowa2XsQcXXCi6uaMbgY9mFEWyOX2uZeaMT8XM
         ++iIKPC2RCyHfHPDdYfXyl09Y3HktAMXwrV8XjhX8mXeIEpvGS4WCcgF7qPqGkBhS3wA
         cDFWmd8NsOjRaOkxl7yR16Bsa31Px4hEFPrTuO6MhF2NQZLhLALDyPU2phsL9zBqiLy2
         5YB6G+icYFrGsBXTofNXC7OJNFFyraWJgvI4jMQVp0IvU6pyZ7QJfJ1RowaX39iQSiBL
         kjNw==
X-Forwarded-Encrypted: i=1; AL+hErHCk0rEkgHM3ywBrkI7SvvOJfNShlypMJtVgG1wNvMqFoyD5cSoFWu6mbtg32DONIzS15HFeOAwZVmskkna@vger.kernel.org
X-Gm-Message-State: AB4q+uEBwO0XlM0cyM8NTqfubp7SXF/jyioh9uy5cKg7N+/Hw/pRhZGY
	dHxIJeR82/U1ICPoc+ARGEpVD0h8UYBh74l2+p9KRQavHlpP+pjqaCkb
X-Gm-Gg: AZFdTZevDR+D6VjBvM4FV5beC+uz2HwPAOo/ViEnuAXIMHgUuUYUzo0Vtf034wdfMS7
	U/Qhz8YAe7hIJ/QFLOWWLC4+6g4gWa0z/cjNulhokU1wbSzupzeztplp3VYuE7no9/B4WvRfUpm
	UT2LQULqDTE2q+LuoqeKCI6cSr26jd46ARESG4TBfj6TuD/Jt3LBhOxZCi7vWW/Gf0lR69xsNDn
	Cygby7ure+fYFh+MobIDk4Trpq4lkdXPs8BQkybCV+5aQnOgVdDFhKzYG2QxlO3szINztTJAuTZ
	K8kFPrzUHcOjkNdF7186qgbq7gxnG7IxhHcZGYEnJPLe/Hfd4VICYz46+4heEkoAAuJStjZ8CSp
	Z3fyQDKqeE+9Mmx1eS0gqZ1eax3zF6WLvNLaEc7xvUPqiBzkzZTcfjn04ngSD/3hMgApgbigl7i
	x8qz6wBYbIE/pa8DRf1xwqL/L8xRzz0xy7RvifOTIyquVM1XkPTDKL69kFmcciLuQqi6oB5UWAs
	hDf8GGg05s0iwkeG6bjiwsk69KHJZq+l8915EcrGq6JBd84BWgUDmSf3nVJfBExFZ858n6Sjnu3
	32DV84ezNyTkncqhoHYu3G/BXtRszw/gbGThylKxYbcT2Q8i1XkC53dIXizFplwbb5LEqRyJ0oN
	UyX41mK2HZJAl7GqdhRu+J0EVM5uKCHy8S+iwev+1Mr+eqP+/MEOKJ5n54WYlRLp8PuG6vl5KZt
	aR0/4s18j6FRjo/6Yv/J2EHqzchKEQIcQ=
X-Received: by 2002:a05:6512:619:b0:5c3:98ac:32a9 with SMTP id 2adb3069b0e04-5c398ac33bbmr76776e87.0.1796516562074;
        Sat, 05 Dec 2026 16:22:42 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8eb67sm1901898e87.60.2026.12.05.16.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:22:41 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v2] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Sun,  6 Dec 2026 02:22:36 +0200
Message-ID: <20261206002236.1635529-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179650769062.3148.8280707500727880191@kernel.org>
References: <20261204210624.535124-1-gabin278@gmail.com> <179650769062.3148.8280707500727880191@kernel.org>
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

On Sat, 05 Dec 2026 21:54:50 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On SMD, this patch adds a way to lose a packet permanently,
>   and that packet can be the remote's HELLO.

Agreed. In v3, probe passes the held packets on one at a time, with
interrupts enabled, and sets the driver data only when none is left.
If qrtr_endpoint_post() fails with -ENOMEM, probe calls msleep(10)
and tries the same packet again, 10 tries in all, as SMD would have
tried it again from its FIFO. Only then is it dropped, with a warning.

> - [Low] The posted/dropped counts that qcom_smd_qrtr_post_held()
>   reports are wrong.

Agreed. In v3 the drain calls qrtr_endpoint_post() directly, so every
error counts as dropped, and the warning prints the last error. The
-EINVAL to 0 conversion stays only on the callback path, where it
tells SMD to drop the packet.

> - [High] This problem wasn't introduced by this patch, but there is a
>   NULL dereference or use-after-free in the unbind window.

Yes, this is older than this patch. It is the remove() problem the
notes mention, and the fix will come as its own patch after this one.
Clearing the driver data under the lock is not enough on its own: once
probe is done, the callback reads the driver data without the lock.

pw-bot: cr
