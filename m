Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222688;
	b=VbrWjjDnonofqw18J1ANp0cbA+KWvNU3ujrAJ3qgx5Q6GRVQbwKYOTGIn3LaiQ8BMCqV
	 tAYMeD0dIGxuOnDXSBFWZTlAxjbEpKFqxEGBMiJQdPfvp8kgt1BH0sSJePjdsBT124ll4
	 4KGntmINxoKkkIBY9LF41TuT2ztN8+pV8R8dSanPwwaF76CGvNwnp6mLdlIXMUrrAzPoq
	 lWvFAiepQSAAXNFaJIQGXVfBW2M20GX/anInVbX3D6D/Xs62t5kdcf2yCDTB1Ck87enyg
	 9ytNFU25Ycgz14iu1iINrqFNF+b433Q+4M8No+lvB0sX/PiLKC7zSYlmP3dSv7y4jWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
	b=ziJPPXocyPiyHzN32WXdQ82lyBdIpPCFHUsbsrCHRXoiWT8XB4tnQO6QTlHbfofZQJPq
	 OwN00x2Vzgw5/4eZw7eRO5wDqPMKd06/PDfoP49Bg0fhVz9HA3jhd/mkGcP3Seo3OM4cC
	 mRhuM8+CPsN5eS0lzvaOd0sPm3xsSkzZICw/6sCGL+sjhs3ad5jvSNQGZEZrwQyVGvIU4
	 gSuA5curEPhaDcnHypyU7fDZp03x8sV/81/dZ28pSIx6oupX7JAAgIWqFKBKXEbR+yrcA
	 Fm7yjShYGZ4LNEedn4qfrN23oQT+4W5WASw290X7KL90J21cT7RwO4V6n8zq3ecGzoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE64606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3191718a12.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 20:31:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222687; cv=none;
        d=google.com; s=arc-20260327;
        b=Xxa3QkAJbdrPsVb7qNOg9StOCzcjCJUVV8WaBUvABY7355l8f8JyVofWw006eL/or7
         n7E1C8Bl7iToAoLJV1X3lUDFNnMY9gLmaz7vUJci4r4CMZh3ADqnFs0cYuBPLBwaEuuk
         uA3zn5qwT0aghlmAdtqQO5lbQA2xUO2+BTlPTgMWZJkfzZrXu2OG5wqsYMGzZkUYy3zI
         86cTMpUITA42fIBSnahPvnFtqWU9W/CmnmSKNcfrxukI3SwmlDtyx3RXft1AEphEz6uN
         s9rDpho4lmoiyQjTyOhW9+s6NT9hdTItzm1fA/pfRsETEGbcL/5V1aquanqqLrE6/MPl
         xlpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        fh=sA8w2fhviOgxUc6RWSen3IAd+szGf0TDEHHzn3U4x98=;
        b=kMrKGQd/NsRkKWW/faa6KRA0BG8kjcLB5kabYfrMsSHCoKLgNKgfuTMc6Bfnc0wDs7
         0FiLM5UKwRRer2Y9emV1CWtiUgXZFMY2zIPseW4jeC//9jgmJHP8L0GYNvUJ6i2iUpcf
         OBDPHGrw7FQqyx/MurjgGTnmLt/ZNgKhMkWT1iEkqm8EnD8OrFtmBUTkD49ztUv6A4u7
         IMBclaO6sXVTyMn1Owcs9GY3qbRmTza96rPax+qBQEPNPO+XaSsik+8G9kRL7O7Hfn4e
         uUXUFdAtBY8t0tc/AoSy+87QQF1wnoC8rOoStGpMCbFw4BEwVsLCLk5GI2s+GcVYwVSC
         zP7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222687; x=1797827487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=IyM9LeVBFr+xq11i86T1q5JvaBF+49YlS3MpCx1M8PQIGZXOjYQEu11vNAgXW6syu2
         tOgYk25ivztYt3H5JEHrOPhP5ruSBEFB3/bgA/uhwiXE5+yXBreO1hH9m08yVnD7Mm7Q
         kd/tSU/eGKDGvctk5JZ3aa+jl6lxDTr2cYGqCTamiXe6iX38l0B/VRodqwix4LaaO8UZ
         dQZ1iBp18AjZj8mMeZl8i/ISDsnrU7kdZ78B9Hu8A0IcxeTQ8ChHt7TbRB55g8Sd/nH+
         e5aw+97NiyrH13tK6NSNZk5a7Z5BKMWuZymEKFopnwX1CewGKYSHmEwB7+MfGL8Sl6S6
         dq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222687; x=1797827487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=lPnB6JuLEVCvr+DTAD18jym/PFgJYhglJZnt5W22lan+jlkTMRSHPUrswwVoQpSoiY
         dVtu15TznlCUJjUebSkujg3edCDLd2uizqw0T6B87tlVB43/MfhD7IztQcHSkvJDNCsM
         quZzV5cRhYhrvWFYJ1DWBCN/EyW8fruh0JqPJzj/k8h8tXKEX7TuEbEUkmPL5bJF/HWe
         6VdMjldap8nGoxmeLdXnLPIA3SZPxnGunSKZiq+zgYQCdVy+72tsZ8LLS9jIDB2ffR15
         9v8mtAqbp/5YRomVwzCUIwxISw8JDne4N7+smTIgaYEYoeweFWQ0AtQND5uwNaK/7F+C
         30qg==
X-Forwarded-Encrypted: i=1; AL+hErFB+87GawroMrJkIP3ZUP+ZuYbKYpBZbX/tJYYRa8fkBHQ/YPUzzCe9Py//SLrikkHzgai4kWFRCuGSxIgs@vger.kernel.org
X-Gm-Message-State: AB4q+uEx9gNSaMcHBSFjsq+Yic2f22t2tFDn82tHU5v8kTq9zxz9+jpX
	gllT+zLOL7Epp/TVI+YUR6/xvGzL4TNts6LrfFR65BUuxztJ24tYTLm2MrqkKdJMfl46S33vJaA
	JmefPL8L7qMlJB+K8tKKCswk/tXLBNKI=
X-Gm-Gg: AZFdTZf13XT7qUs0GOuCA7Jf0qm5yjeCshvOjgAiCwmw2H4QCLvgAXbKt5D1kLxH5n9
	srQBBjDPVxcgJ1yUdZQDC0it1tvf7IpZwLvd6TraU9h2QS8HhaaWWmlubhCJPMiSWqO1RbPzBD3
	Afsz4z1rMlaxgQYu/lwP9eUp3eZ6ksmTGSkpafojweqzTDawQRQPxr+WtdVphwg51EoOmmqrS3a
	Sm/rTJzRpVsv2cc2AOiTfdhpnBV2gQvxyaPsfdhdmOS/fdbXFL6Zjm6YRY5AOJYt/gbxkhpmEFp
	ATY5TcJDi6LKSNus7C+mzqWSG6UJT6FESHyWieketBQUCpZpvK84uE3HlwSobexEIwnMJteycck
	X1ythkdwB1DCbwykgLXzV6hxZr1Q30LUyg3w3eGXjivo2ivVljaLC4UFrjjJsJc08beJmvvVmok
	Y/po9qY4gsfmSFeJQYeSvzomwDvWg=
X-Received: by 2002:a05:6402:2b91:b0:6ba:b340:4d1 with SMTP id
 4fb4d7f45d1cf-6c3c7510a2fmr2476112a12.21.1797222686629; Sun, 13 Dec 2026
 20:31:26 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722005695.1366814.4337619772375882019.b4-ty@b4>
In-Reply-To: <179722005695.1366814.4337619772375882019.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:01:13 +0530
X-Gm-Features: Aa3M54oBJJaYiPZZPIb3B6oREGBJtamEHLWGGaTmOBcq6fHhxW7GRaBnvR6cLhM
Message-ID: <CAA-+ukJoeKbr8sphqCtRCmf5R+0SGGEcWZg6L3UwanhTzTvGeA@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 at 09:18, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm=
 SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featurin=
g an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cort=
ex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
>
> [1/8] dt-bindings: clock: Add SM7250 global clock controller             =
                                                                           =
                  =E2=96=95
>       commit: e0c8b7ba8cdac9cfd28a96139d2061d70c28726b
> [2/8] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
>       commit: ed1e900a76e022c96be0cbd9254bec998db1fdd3
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
