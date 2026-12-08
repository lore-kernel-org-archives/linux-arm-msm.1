Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739057;
	b=BKrOotMki1WbbG3y2v6DOIs5iEfeRoFvBVuCxX3x/6a+/vChJq0GSE6pitknNX5oOT/l
	 /12bvitbJ4Lu9IlJlUAKF42lizB9c/cNxbRlOtGRtExA0XKvuHepQi8BEPYZDyAsi2AbL
	 6xqCLtFq/65X6Elkoit6X6qU6IJoCegx8ppJRIMcQzViajBtwIGXnJpFFt5rTuWB5LE99
	 ARD0bxqiBNrI37wcCYa+33Zlf3U/CM02q+gE8TyLQhfkPiSL5My3ORyuJtWgHSP/AoJ5/
	 7prTahmAImw6fwJtx3PK2IdjICD0XCRUAT8kWDy08B4g1i5T2C2LTIlJsgug7Bppr3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
	b=jp/QTEu0Eq6ETMMWgcm2ICPenBp+00NO96U5D0UAPkzRAyDNlLisQjz77tPpF0ZewewU
	 Bq4CTkskAghnbG8fIPIw/ZgKBcQBKYv6bbtYsgwC1ZoU8TH4Rec8yLWgxi7uMp16tUU0X
	 LzXdJinoM4SufGGskam0IJbjPsf3+5kKThPLpti9Scv0oWmAK6YlUCHxpF6B8mheZYvC7
	 +Z4RsQeTYcMnlX7r7I1OU0IDfhiRlMvkiIeRsrQheVATDlyi9nT9byeWMdqISbb5m99Yt
	 z6o1LHYV/Cn35rVq0uZf1NQVG4rim9NDFX/WlPenQqXneEH9bvOm/L2BboUgPtcuSow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mW2BWxCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8B8606A688
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 14:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8B8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mW2BWxCK
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso1402320e87.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 06:10:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796739053; cv=none;
        d=google.com; s=arc-20260327;
        b=Z48JeTX3LECeCs3JHbuq+9zZio1rNilNfgxZhCjn7L/Gpe1YhSW6mIE1C3TNKoCbHm
         YmTbtLhBOXjvGqxTaGLML+NT0J/G+V/3mvRMEned7UPfFEHAOaQg0P1cBZtxCIb58+2p
         LfqUcCeDFb3Z8VtPbM/F2hMCAwQHCNpB03QETUHsBNs2SS6hiwr/R2mObCIcP/wt3N6R
         teK0Bx4+fLY2Bm7MUUHIStcTspQhj7kOqisTblIbAUigK4jcovOLl8rW6AFpJGrBZIrj
         8x9D+AD1NVzPlJJnLPzokKu656mI0nif3vl1QBS4fsXmy+HraQGMF5Fdl1RxpSaPkaoL
         wdwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        fh=i4UwXr1/PpLRxct89irqk6E8TCbK8VVdUzTMPu0u37g=;
        b=QKoS7T7Fu+K6+uHGsH3yG9PKOu+fZq7OFAxiapIPaVyB6n2Jpizpmu/ecrd0+iYovM
         abvIe7izGFrO/w3W8TsC2dopIWV4jWmWBLcLQfVX2TjIT+PnfDLtWQFLz+Zh9RUsgk9T
         ejfKteWcBZLTMdPE5jYaf8ld7fKGPDgTc+sVJQ5c/pzfjWufF2QeYZsfl6Wvpfzntu9j
         4SCF1d/FT/ea/rVBGUEN3Hr45vdX8Z1JMHainm/zjs9uXd3UR+FJR4VAMjt+mrBAH5qw
         2pPDduS1O/YqEGjnQ9gFU0PGZJaKhlfMitt7rUMi5MZJ4RFWUcQpvbRfyHMzZDchK3XK
         dRcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739053; x=1797343853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        b=mW2BWxCKpHBsBnOvLA3et4ZTVPM8YWGk70bWNosYe0MaH6e1YxbWpAChV2CMPnsCZP
         SyAIEUOQ7IpdbQ50xBw2CZ9H+jiqc4PB0H7jCAoYHfE5MeYMSy4pYgm7WvGbCdRGU1fs
         EuH4Z9Jk93lEpf8y9lgOApy8wuWtcQMta0vaonVozKzyTg/JgJjLFa96AvrxVFW7FTCT
         cF0iGGQErZ0GkJWTLEmXeh2NKzn9CeVdWUD/ZMdsN+IGtIT5wKTkh9z7e/MVc5S7HwVy
         HgRmGEAJqihLYmI5vU7tAA3uDSNvJ+03IrHEUtoIcvn8m7D5j2Dq5bFNGsFH30u3gKUX
         VShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739053; x=1797343853;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        b=jt2a4ZsO8oKElyqSasbNlR+OTPnQbFbBzh9rMn7UtqiMG8yTfH895v8CRJUW7CtJqu
         NJAqiXte/6T58EjN+1cFcwk9xc7h+/cYsiQkbcqNivbYWXHqifAmd3R7RswA1oXHhL43
         /K46LE6/7jAOVC0n0Hl8WCBivmYAc+CqiFN9gycGkRd9yc0UPTOynpWZGuSizGqxM3p5
         Im9cdbp6JHJ5zOhizOP6PneGZjNicVVH+AEhpCFijaKh2kV+VeoLo/yThpTzjnB9lu3q
         aOHQjTVc4/bYdAG0vYmiirq1ZtFDY8dWKT+gm07t+s1FIE1e69d6a3e9Kt/SY2jJnq5w
         z0RA==
X-Forwarded-Encrypted: i=1; AL+hErGqSg1qIC70TsTa9Cb6BRFGsWQc+BWuAVvJ13gT9bx99P9N8v0oyAM+LvJ4YDmxX4Wy2rVjKU4+iVB/z925@vger.kernel.org
X-Gm-Message-State: AB4q+uG3eri17K37TxD3AROaXc001yfZJ/UAzNBEIZS2CXQa70RHZfUa
	mNRAHDjs2csY8gOQ5HKMNClt/ZEjCmKKin/F138p5ZZaeFmu8z6XvVoL75ON+4n6qWsub0aORYy
	T7PY33FMiM0mQqnkvOdbY2aIPwsopgBOIZtBdGNI=
X-Gm-Gg: AZFdTZfWg0/iDeqHK+TmfdKNJcP9iduIICKcQUyWmzYfn/Su0dxCNCp62+noG5zjNGr
	IhgWDK4EyfnzUmWS2BlHzzXsIlk9tS47vl0ECiUeTKGymsRj/4EvN8SkBQiMOMSmyYip5QjAnSw
	onpvPfoumyvpgDpGu6A94NRnwH2XMcOFaiJC9TWqB9NoXJJGGh7aP1KpNP8olyufGpMwSoD332a
	tSU+TwJdqKmhfxRAWE7ThXYagTl61ly6JTTJMpl+Q6DU4pNU6rn5CIiWaJO4YDMAsyR37aDuysD
	Pnmii2RA6PuyM+Tr1Ui4bzT5xHp+sNSpfEiPu7tSOUb1derZXtLC/jMPWg2FU+5wpXt6AVkyrmC
	L0MdKZ04RoDA0QLAXzvPG4LGlZX8lP8QTMfefnC/NLx1+gz0v5gMSxZqJs16soPsVQuSj1YLS7V
	RK7seLMxQZbsHTBVYH
X-Received: by 2002:a05:6512:3e0f:b0:5c3:97ea:4dc9 with SMTP id
 2adb3069b0e04-5c397ea4e57mr2040174e87.2.1796739053275; Tue, 08 Dec 2026
 06:10:53 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com> <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
In-Reply-To: <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Tue, 8 Dec 2026 15:10:41 +0100
X-Gm-Features: Aa3M54pGqBgB6Ep-2CeM2aj-Bqq7IiBdFLQWCbcQ5wh6sL15wBxA_zaIfd47zC4
Message-ID: <CAPcTEm-mYjc1C+R00x5_a7KOSADxVKo1o=ARbaO8vQSmZRRinQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Val Packett <val@packett.cool>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 6:18 AM, Val Packett wrote:
> In general, this is correct, but what's the rush?

Hi Val,

Fair question, and sorry for sending v2 without answering you first.
There's no rush on my side. I didn't know you were planning a single
sc8180x camera series, and I don't want to cut across it the way I
did with SLPI.

I'll hold these two patches and resend them once the SM8150 camcc
patches have landed, unless you'd rather carry them in your series as
they are (v2 has the bias-disable change and Reviewed-by tags from
Vladimir and Loic). Whatever suits you best.

All three cameras work on my Surface Pro X SQ2 LTE with a downstream
tree, so I'd be glad to test your camera series on it when it's ready.

Thanks,
Robert
