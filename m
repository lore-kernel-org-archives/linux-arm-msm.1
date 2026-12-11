Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979456;
	b=E10w2rPukj3LTg34Ji0GaZKeJvg5Jcu/Di5asamuG4zCnoEeACjmT2bYoG03uusl/9Li
	 GhKQrRJQIpXs7P/rYvasI+cIvOhgta4k91jmvpbiW0VYFdRwCkgUnCHZ+FfeXkNekHMLv
	 EpomPlT7YoVobWx6uxxXEDfmuLBlLnRW3Lgb3wneCfcOXZ03doP11swvUMOnkBqwshSdt
	 AMYh8vQpH/xNfwRQhctk9HoMYxdYX0fxdEkYQNvaN9vWhaUoekV43fLSyX2wKAUg8ho6x
	 u12c/t33Y/70TvM+7IDlZiBnPflzpMqEK1NKnY0G3mmNaL8c07n0oh9XMo6k49H08rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BVmIab4jzMvJe0afUlomaCmOT5GKbimD/kcPagzlLd8=;
	b=BIFzQOV9COiXW4uL9CciYAQY3JOzOYqCBXejKSUdglLimZXZYUrj1QzD4SIaYTajRz+w
	 a8eLAi8JbAx6pJBrA78iyyHDIfa7aQjFUyqWK5cZU7/0+3KiZVYB6c28TbSY058iP3xhw
	 JvY5DKt9LURALHgvnAuBH+OHiadviJblsQrBsA+BBGh8EOykaj/w3ka/7p2/bZTWeuBar
	 3rr5DzxLZDITVqMOQAZcOb11SjYnJmKOA1L86+eyJpSlyp+JDnCVJpHv1TUy30keaO6pY
	 t9ZPjlqWsgNjU4oSQVdI00xZ4YAiD+IVxxK9b4KbH3l6Q3/PI2sKL4C1IJshCRVKo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lkiqon0W;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33676606A680
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33676606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lkiqon0W
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ceef2408so104859966b.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979454; x=1797584254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BVmIab4jzMvJe0afUlomaCmOT5GKbimD/kcPagzlLd8=;
        b=Lkiqon0WEgBXYXMBGKtV4HobcyIAMGGnLPYxg/iPQSLU16+2Y4D1w4mytWuhEhO361
         k5j2kHPA1KepPVS6SLUb3qhQ7qviHo0rijV1wCr36KWNrVVHvwwYfFpI/d3yX3iBbs5y
         BCDXL90aO1+pHQ31B83scx/QPlFHIB7TzK9pQ5RdScHqAcoi1JotsAzXKboUwXErZKgt
         9PU8ixORlr957Ya86gtgbZcaqA6J2aTBAelm9qexQNsdSEz/S5h2zlM24skYhR12zbkH
         n+mfmjlz4P0rlz5eaWcMcxUm1HpgAw8mWVU4Yz8FFYJLnXvN6dQW9Lpy1WKJsJV9a9n2
         /YOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979454; x=1797584254;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVmIab4jzMvJe0afUlomaCmOT5GKbimD/kcPagzlLd8=;
        b=eNt5do/5ztQIUngr2QQlLHRjOJFujWhfALYxmsVvAdy/OVVvPNF8eQEiTIDDh7MJny
         ukOr9I2niXcHrI2+4O0SCsbe/lM2EDEJjxn7nouXwPKkBmWdiZYMHX32HalpMCNbJU0d
         blIjdwAoEktYguif4bpBDAL/oUuGzMjaPK5K5OMXyUYxxUG38l9af0ncDEWZnuTWfgpm
         WM1JMM2dyKTUHA3G+vDvDrXAfcEiSFa2IdIhAyrax4OyYcuki/clIxZrcrwl4NUYgVco
         pqhRPpOVpqX9VEVWSML78xcVDFvZt7CRJ6nvcpgIYWiGtXYSQWdirXYE7RtlH4yP9fbw
         LoAA==
X-Forwarded-Encrypted: i=1; AL+hErGezgHmC6w4YvccB56UEHW2NJW2gRLlCvBfqQOxExvhjuU/6H2yyMlaiT1ESflF3JLZx/E02dGndbYJQkC7@vger.kernel.org
X-Gm-Message-State: APuU4Z8JL9mBW6Ot/eZ3SqE9syRh2P4MIQ2VIbYFmyn/H8dyz3Xhj70T
	cIl79IV5cZ4/FHYvBu3NJzgnZA440ap/q+vd8mHOILgmMVbTnhT8yAHv
X-Gm-Gg: AZFdTZe+eRP+2Q4Dsugo4098TtRBNyL/uZ9Bx22JkBWvurgIKYm28/f41XKAitAViKU
	MoN7XsSsgwrMYxJTVUhFPGui/4s1sRcqCY3GDNKlOFwRgMDU8ldIRm6sS6wb5yZ3t32bSELFNcB
	PPwGZnHva2x7nArFCRPoHGG6/nbmSLIEbcflLTW3ifg/ZKIUdQRZgVPCwPEn6V6C7588AJBSmiM
	47i5GHVqYKFzXpK/voSv5aBszKfqefuTgZhxu44ofVGHGu/rFDYuT1OMDPvZdknRvsTYv3h0ebB
	lZzuxpXrDel94j6sX1qQ/cDY+iQ6llPfv60YGLJWjPwp7E/K2c4grPYkk6NFFwTUe6OwOfd+dE8
	YpiyN7bOdIoagwlzJtD50hCOda6t5bG+Rk3LaBu6elKpJHUnaAoS408+lH+sM7sK/X1FN79VjOs
	IxEFYQZMmxD1l2cCDT1aZJi7fLfcfttY4RYAS7CRDA0JetNsRQYS4rkfyDiwNMlF1y2lLhY5kI+
	3hE20lJYpTBds4qHqZqOIzx/aiiSuH+cuvIlIRUxPyyd58paHpQm4uXsj+oDLp+PCqfsnwyuWa6
	eUXRtJAGy/4=
X-Received: by 2002:a17:907:3d44:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55d0cc1ec5mr122911866b.4.1796979454391;
        Fri, 11 Dec 2026 00:57:34 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab160bsm58099866b.64.2026.12.11.00.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:57:33 -0800 (PST)
Message-ID: <6b1bbafd.b73e685b.f8bfc.dc39@mx.google.com>
Date: Fri, 11 Dec 2026 00:57:33 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Guenter Roeck <linux@roeck-us.net>, Casey Connolly <casey.connolly@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH v3 2/3] usb: typec: qcom-pmic-typec: detach the port on probe
In-Reply-To: <20261201-topic-tcpm-qcom-fixes-v3-2-8dca0188915e@linaro.org>
References: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org> <20261201-topic-tcpm-qcom-fixes-v3-2-8dca0188915e@linaro.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Neil,

On a Xiaomi Pad 6 (SM8250, PM8150B), 7.3.8 based kernel, Apple 30W
adapter attached at boot:

Without this patch the adapter's Source_Capabilities arrive while TCPM
still has RX disabled (msg-rx-discarded 20, msg-rx 0). The Soft_Reset
gets no GoodCRC, the two Hard Resets fail, and the port stays at 5V
until replugged. The Hard Resets fail for unrelated reasons, the main
one being that they go out with the Cable Reset frame type. I will send
fixes for that path separately.

With the series applied it negotiates 9V 2.3 s into boot, with no Hard
Reset.

I could not test 3/3 here. With VBUS present, this PMIC powers the board
back on right after power-off, with or without the series, so the
off-state behaviour cannot be observed.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # Xiaomi Pad 6 (SM8250)
