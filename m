Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285453;
	b=TEI2Y/in4AK2JrIc17srYBAjL7d0vxGBO4xY6klQnZxhnkEpOQiaUtbTzagHE88d1bwA
	 UchL0FhzzmJQQx3JJsK3Vs7tEo6BT9FD1G9CMHGDP/dEuzIC7vEX2Zhc/fOFRvYttSN3+
	 2KDZWtLyEBrMLU+39a2U+rDnm9LDfDUyn/g7bOxvo2n8rkXviIWB1sJpz7O57TIlDMe+/
	 3ZjDiytBYRG1+JttDyVgBc69wM/8UrYyT4c6/sd8ltFE9IPlNjtCnuFRam39rCOZQjMCw
	 T9owxsqlx+kMMsqBWaXnJvF+Dv9cAJyMkrbqAZ2P24ElWb58KuHO+j4QA5DutdArZbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
	b=vr6mjW+IeXWT21Iw3gYnfA09AekNYj8f+7+KFIjB1KW2nr4XW5/1X3ihsZ7187fOXsZL
	 pthJz14+NCa+J2ZDJfjVWXSrNC2FfXNjKl/QCD19NPfGIGCHKt/KcJN2sACrWT5vsmN1q
	 BWYukGFMe7aaVENGTTE7t4ZdegNIxgFANNgHyorcFDuZqJ6d9KDVlOnArFd8h2LldJG9g
	 bqSesKaPJkHky5bevIZKg9TK6TvoMFh1jAGDHTp66MPzRBbgLtajnAmf04cTu4XB3Pdrb
	 Zfc5gqvPKoRCIIxm241ZstpQX6jBnIUMe9SuLIQrFfmt5NAI7uS4lc6VgMTXqdOYSrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDks6E1w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF18606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF18606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDks6E1w
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so1347031fa.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:57:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285451; cv=none;
        d=google.com; s=arc-20260327;
        b=P6pQ9bNrYZF1bNourSg8oWia2ifY7jBTU6moMtbKySSEqnTbmTyOo8GHvKGIjEr1VO
         fCQq1ajJYPVCJPGABRYZ2KXHHW3ldWLe3B6U0sDOd52grXIMV8/cuKfeNBzrsOpgTINu
         uRpeYbxUi9Djs8KmUPlXBm5nY2V/+aQyMCX2Zyylv8jEjQ2S8Uj7CXc4QoEoRAIJ5oya
         tWRPMt6RBL2i2lWo4ysbNdtsRhzixTKn+h/JQhhLz3wmL1xlm2QZURN/sA5Q0sYNqk2F
         a4JIeQ3XEfdoX1PK10YOuwMeIRbi6xPz3UJ/VrwNGDaaQ/aEIdJWuLkWTKL4eInxA6JV
         44Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        fh=OpLBoD/hmWo0vnt0eVDVRpAqNDcvDrbMGMszAVtkjno=;
        b=pd4dCAHbh1LnWo2Z7FCOsvM7uEIwq3Xd5W299O5z/tIhYEAI8rSrb9OcyI/nIQIxvP
         15jlIvlJhdBdXnTdy6UYwCH/2EK6SiUNErYMsSORvUKEBJBXVU0v4VFJcfRKXwfjEOT5
         ASM83Oed82bJg5TD5C/MWkFLZmLsxBO/5rRrB98F1Qx/h/JbT84+Lyvcv+F+cWvqgUyb
         kYAMLH9ds2Hw4oJIXHoOZkqwstIMkHliR6Y4ocE+7WO/vjrJemigm10ruIXU4Xl0GB8j
         Ufu/YWneYGmBW8KCev1YkGgm7xVduMLtCRv9J6+YhwFZ65ZT8yHOCOIMnL18Bq5rKcbJ
         6B0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285451; x=1797890251; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        b=EDks6E1wsSHnfIYSMgz1MzD9kcNaN1e/4XMqXr0FJBFiE/G8/LNIk2Sg984H/WCi3E
         ZI9By4saos4MCzEaW1KNxW0inmBcqyQANfTuS7O6MgdGOTJGF0+8k0nya9RDK1OWlxS3
         2RUgd+wfP/ImVT9MDTkPCvLQv50EoNRttDlVoEApRBfRStYgxFEO1ez6aFImuReGRC75
         iRKhNulxm3ByKs3cE+xC9cATI7uIzqx8U6jgvcYOotCSbppTzAdAtpV1oOXWjZdAfOyF
         P+5GVkE4++KjfRAE7TRPxoR8ZWK/KFG+pBLG7pOkiWSGQdaz+SPxIgaL5oiIGJeOs7uH
         I+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285451; x=1797890251;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        b=bj/xO3GQvnZsOneZkx33apCkhWmRU3esfxrwnXXAnwINPVDiRBhRHMCkklLvk6x5nJ
         /k3NY6uT5PlYat5PRQw4yMm+MALbwRpaU9avyR5J2U7GFrYeVe74g3BlO7y+4jMuMfB0
         v/w+Om9j0pJnpzFg29Yfoz1fnFLV1hZ/xvuGvNbnHhO71gzoaP+d/D7J/HdCgYToYLCt
         iGHZu4dVWpZlSmFj0lmEu6YrFROhCNmwLmWvriAfiS4707LQPzMRaFSe8/R1ysWW1Nzr
         o6QzDqYYNR2DEj8OOKR6SvAu72bkHi5nbhFMje+dGMIa77WoYrn2FwU2qmAAkZdFW6+8
         m/cw==
X-Forwarded-Encrypted: i=1; AL+hErFVCJTlPbq//RD9sh2k2VA4gtMJY1rLsbedlsvh1OqhNoale9tZ3xmtzrCaaxq1u5ZadCxmdcIhihWf/01U@vger.kernel.org
X-Gm-Message-State: AB4q+uGZCu4ebz9VeJ3iYcx9IcRyJmsucK65YRfQFh8YKH6UaWeZrvR+
	HkEkCbNw6Y71p4W+xEpK1yWPaLtXCRcHzgHw0rSfBn6IPcD8OGRK4JafZeYGMFCqFbhKUJx3ojr
	9pUqmkXaQW15oZNCL8hRNkAFQPDj1Z0A=
X-Gm-Gg: AZFdTZe08EKMpVOepCJSNRAkCF6Ozl4B44ngbwOTDsgxcOauB70dcgQlF7RhMJTk/SK
	IRksgYxeh155fcLqV1/8YOlFkSE029JOkoBue0iLpvutgMdVxMy1UERrmgMGRpM4SB0IQRh/h5R
	eEzr4284XkkU7ZrVwxOLpt81ZUAyJPj+KK7d4PxQklOcQSddTCKDScdAa2LB+DIJ7pXxqRljAoR
	0Xevfx3VJADhIReOO6S5a61S4HkIxNBznSWeRc/j6HLdGG3hhGQTfqeGyV/vx0oEtzEXTT/xNH2
	bUz14NtXO3Zr451v+yfi0+XpNjRxttOqlFi3dQ9eRkksVhgSVB9KPCznbTN1htK9K1WlaD9Kpum
	Tl8AFGXYJZjFtrjNxR+dF5Xh6RuBzYeWwfhtb1liJSjZtEZAKfwjCnxf+jSnDdwWcxn+0HVWxCK
	szqMNIqyXEiw+6NWlYGkkmW0u3HikV9igmOpHzeOpRVP+XdVHiT+7CcdK1hCGVjyksOjhZa/1N0
	w==
X-Received: by 2002:a05:6512:2552:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c53f0c1bf0mr78830e87.12.1797285451010; Mon, 14 Dec 2026
 13:57:31 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
In-Reply-To: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:57:15 +0100
X-Gm-Features: Aa3M54r53g_cVIiBQX4wZlQLgab0YSAtVBap5ww8e8rFPALAwBayY6jUjyxOadY
Message-ID: <CAPcTEm9Kk3KCQMKRbfBLitgFOt3vHak8N7tP6HSoz=Me-3J=ug@mail.gmail.com>
Subject: Re: [PATCH] clk: qcom: dispcc-sm8250: use clk_rcg2_shared_no_init_park_ops
 for mdp_clk_src
To: Bjorn Andersson <andersson@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Douglas Anderson <dianders@chromium.org>, Jonathan Marek <jonathan@marek.ca>, 
	Stephen Boyd <swboyd@chromium.org>, linux-arm-msm@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please drop this patch. The same change from Roman Linev has already
been applied:

https://lore.kernel.org/r/20261122024001.375239-1-admin@mswin.me

Sorry for the noise.

Thanks,
Robert
