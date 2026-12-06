Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590585;
	b=mK+5G90jBd0MQH6RB5kpMCkQmsJ3EcBqlKDlbpLfZJJdT49x3XL+jMXonUZTDpl5nynZ
	 3HEujMF3jcrxYUAOrq+4p65ZfgZFiJw5tONtP/D87KAPMYibt6hUK2qd980lWnjRhZgaB
	 lKsQCv7OFTificaOWVlWJmykaWpds3aDFgH6Y0TJQSzoENowUqPipnskgfsrAmAPeEUbt
	 2XcfeRfe4ERPmLsoe86MNzCOcmTgvtGc0a2pIHDASnLFsPwOqP07VbthUjad3b9ShfrhV
	 Dk2roxFUA6bVMkfOA8QYOdmQztbXmIkAuTOK0GLRFFPeIlRmb1T7XUL4TpQRUT61Inw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
	b=RUJur75oDYo6gvRUKnviXJA5C2FttQaOGtB/9D1KIHqaNRfM1c+pKen0UWLbDsZ5XK2j
	 Ls47YKHoET//Q2UB6gGtybAc8ssTYosDHnzY1UVPYMGIOWKx+xR8DuRuqVshy2tgtn7Al
	 /EIyz6xWLxeOT6i+376TdEU4y64KjG3xWLPA5EkiCwb5bzCOBou9CK49FaIaACTTmlFhI
	 AIwVG8zUiGnb9yk3pSJc/JtmGdsVPsfz5tsG5aTj9ZFuUq6w4cXU/O/BrFmf/OHK8CHXi
	 mBe8P9w9NJ0Jl5MxEVUJcr0fK9K1amBPqjKab5nn0yN0yQDlD5Ejwjj2GiZqysIOiYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUBZvGFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F85E606A330
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 20:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F85E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUBZvGFI
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so184537e87.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 12:56:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796590583; cv=none;
        d=google.com; s=arc-20260327;
        b=AZ8pHmyIYgttJKTLjwJbNFMI8rdFYA55rfdyP/n4dKkFMkFSp2tMMrRhsFJ9UVYxgq
         Mxt7e51m7nBf2uFWcOVibLibAH8Cyuwdy8feqYqBzDQF0wkB0bE4WhMXj8+9vFb0s6JK
         VWlD0nEISYkf4g2b2i1NDhNivsQioMwsgZGAduVqRqdeDBjcqrcL39OsRVBc5UXgfipz
         uMCxCIDHu1ORnY0OetI0fuYXiKPcrt1hUndROB0ubvl8QnAsepTR8XtATjknmyYIgMDk
         YLXCepEDHBO2YxRjlXHno8T6JYToGX165tumuqSuo9BxiCv7qTQapYJSeZH9aSywBzK4
         SC4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        fh=Tin9Y4Zlr6Ys/Rt6r81vujlfs8IrHimclRsDrzZd9L4=;
        b=SkXK72nI3cw3ymOiifKJuqY6MYARuwvdu0eUbyqtmMJ/oAQGxpHN51IIU9/M1BtG+l
         fnWROleF99/S6Ig8K+O8MKm6mLXp8RCZO5ZJHZS5241JQBUMt4I+6a/nw4iKCNwEhJEx
         pZmIBMnelzL7OdIlQOtQgexu3mIXQOzmXRAple6KcJ4+3gyU2m91L+ZmXc1wyoDu317T
         C94SXF8TckBXttphbEbDnvbPUPFEujaz6CXPPM+RWwa5Az/7QwHpRYZWWKPH+vYUaqhC
         6u45osk2e/NojeyTT5ufQ9uKlOfA6L3aMN5jCXpLd6YvNSQjoago8N7nLzWCSbH5kMZJ
         Q8Dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590583; x=1797195383; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        b=pUBZvGFIYlWF4hRljbwnTDYpn8c4m56+jsdBRfWeV6gxjaampeM9hvWHSpDkm1hWGd
         8vVh3LIp+lfnpyjRkbekALThtxo4jp2mxFoBd5AmXgWSM/bkccjVd7p7IGdxcnsLzsPD
         EYzUAxJLRwgKFj0l+ZUQQDlplWbPT0dRoV4bya/jX0hUfoVqNL35SDZOr6kG+84Z02cJ
         /fWjtFIzSvvrGybMohpZrepBN+g8NfErGZosWFBJK/EyxxrfHcLFz7AW71lvRWv4OIMJ
         n8mnvBZ1spuC29imi2Sd63KEJu6lkO/4RQiPpElau1GRB8/HpIGMGlWiMkJbgt8Uebu+
         LlHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590583; x=1797195383;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        b=W3E63SN61+/af+dKB3AYzM6ovGPIgBFu5dHwtKYMxwwCPhroCsKszHmKenr6fsAWpu
         QHVrHBLjc05kqHoPN0zdwICjBUx1kSnLrFql5uXkAnMlrC9MPnR32iB99BssBip2C1Va
         nUDMWiMKEVm8v+v+aOcqt4LbtN9FyIn100fTBhaXJekr6KzqDXE4j/dyhIP4jeIO/2Vq
         PNESTaeFcMOME16avQbU3sqfyzxKHfLRmyLWDZEUci5pFcfpl8D3yQ3KyURipBnV6S4s
         pANFF9zwKk2l81oAHSGCOhPFiTjvXHecPh83+HTHuvRlel0L5x1jnigPUubmHrghouw1
         PDnQ==
X-Forwarded-Encrypted: i=1; AL+hErEivapv2RP5u+ytYCS6N3UbQt4Eelj9ZzcjlyuCS9248/UMkBbkqU6nTano5xfjrCw50tZd7HtPltoP2iCr@vger.kernel.org
X-Gm-Message-State: AB4q+uGOXXN0d0iUaQnl1HjcdbdSY9TKHsDVrdv4ifhOOu1w5drr0/eH
	IUZUZXdm64vnJ08xNuNXZdadfXsk16plBBi+yyGnD9AiK46G+HNy5TIiNapfB5ZEchZGevNWGIQ
	T+VlTF3AJvdkoQzGEj5827g8b5kynaRA=
X-Gm-Gg: AZFdTZf+qa9t+ksB9OY60Ai5i3h8WDPsNwy2TMkfTR25jK71KcPatxQlOe57hvx/fX6
	dIV2FXUfmzt5Swx7xloqTwqmH+R0wBYpz91eMSaY9TURqnbiovYTgHEKRLuyRBLOp8iB/HXtuVo
	ah9z+bX98raOnL3dFLJKzgBcUAvB7/MHdvE2MGoKiCVxGO+uCpPk3T1TGIfV9kBolO9J1ewTUzE
	NlKNTwcpzlKThkTC8S4eGH50ZEJqin5r5PqJhlXGn4nVExTTOMtbj+iyZpE63XnUGeSP5CpbDQ1
	XtlYCtRq3xlMzFo1ajxnZnlCDS+gQPihGkFJHTRlBT6KFCpTHu6iwRServpKI/KC07c5U2zDv6J
	q13rbiZuBi9l5hW7Y0JdC9sjX5llBHX+akpAIK37VEYcw2Yv1xIq2Pn2depuCISo08OIQ2Wy16U
	owv/qA4Dxp1QEtcMgzug==
X-Received: by 2002:a05:6512:4022:b0:5c3:3a8b:9de with SMTP id
 2adb3069b0e04-5c3861e8b25mr2105386e87.42.1796590583279; Sun, 06 Dec 2026
 12:56:23 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-sc8180x-slpi-v1-0-345903fafc96@gmail.com>
In-Reply-To: <20261122-sc8180x-slpi-v1-0-345903fafc96@gmail.com>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 21:56:11 +0100
X-Gm-Features: Aa3M54pFpu62r1nnPfy1mj7QEe8FNp9IZaLhMmLDvOnoP8wq7XKTjd3FJ5ci-0E
Message-ID: <CAPcTEm-JOLK2HFg=+TJU6P4Av-GtJx-0c8cEgwbivOG0XOGVCw@mail.gmail.com>
Subject: Re: [PATCH 0/2] remoteproc: qcom: add SC8180X SLPI support
To: val@packett.cool
Cc: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please drop this series. Val Packett had already posted the same SLPI
remoteproc and FastRPC support for SC8180X, and that version also has a
Tested-by on the SQ1:

https://lore.kernel.org/r/20261104080200.135431-1-val@packett.cool

I missed it before sending, sorry for the noise. For what it's worth,
the node layout in Val's v2 matches what my Surface Pro X SQ2 LTE runs,
where SLPI boots with qcslpi8180.mbn.

Thanks,
Robert
