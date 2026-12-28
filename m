Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469583;
	b=hQOjCj354S/g8Z0Ze9lwogLqVxwkWbUFRWlY2B/Ghwr/ANQI1MsskIffFKKSPfkXcQod
	 GqttdT5P5y2wlqNScNfpa7ttEIYaWpU6oRCGsrYbrh2eViLBKOR4wSDgpPlzKqKc3ZfW9
	 FKM2q184dBN88Ayy60BqOv5Fuw9055840TwmbBAgT/LjSP05ngKyrGNJs5SmlRtzvDbG7
	 IKzyLdvTEgufZ7Lf92PaFZfhT5T64PYwzqzeENPRHGPkB8n85NKrO8klEcGECm60aTjV0
	 RdFiRrAMXrTt7mweirrwJi48+P3lANH3Vzk/Mk1efPUgQcSuejHv75xWHmc1ppcKYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
	b=2PfdVIZ5SXveHNnYijaHE/oWAam9xR6IvgAs273x400bE2PXDkBLtgPFr5hw5uqO5J7S
	 pmReyhb2y/+2AytwsL29FVy647H2vhyKWseourBiZujqUmXg6WnpLZ+fovsANWqOH/G1h
	 J3ut9hQyCQQjyGvxu4oGGSeAMLJ9SLmH8SqtaTTN4KAtIAfwFiKDC6watiJbicOshnPFe
	 6AfncCszcR9UVG1RDNMJ928o9VJ6HtrxYF6ms+gQCS0FEBLC/HrUfMBmmWqeL+VqLImgh
	 QtsQOaOWqdHwP/K6nPDGGWk7SQIrqT06kNZcQZDFxBbbCZV9nnqQkadTafdEJN1G0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY6ksY9M;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20582606A68B
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 14:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20582606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY6ksY9M
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-722d0f567c5so2822799eaf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469582; x=1799074382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
        b=vY6ksY9ME9wNCyQNjcp6URgp10s76TSPL99kivw6TPrhxfuK0YEA4SxREFRpy3Ws7a
         aAeZjIshdMO7bkVaJ4X/WeBaL1/8GALSccKn36Txi7+T2Bu6QtssvhUPVi+v/wYujwXh
         kk5s7Wk6r1K9dT3MoGldgk//6Xp6eHS1qH84/rZ4MowUfkSOWcsIN4Le26qGrqvsJpwi
         WExdYfXrnJlkaGJ6vhNmQS20tZX+C1ToE+O+vO/UOKop3wUmNnWMcIAShDx8G6EJFk36
         T8kidEC97TiZokoOLObvKuGhfcfoDQYNAUSjx3C9FP9UtsTcWClLxiLmftCP26jwFpcW
         sETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469582; x=1799074382;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
        b=PfBaB1n//ID5jn5ThUnEDiXeaxZUNe/u1VLYEe46ieYR321bBTaB94Jlmk/UGfW8nS
         S/bgIu9XIvzskcdHdrTzZ8fOKRCUXmWszuXedGhqAa1HeOHK5vLCA0w9uSoVTixQx4VV
         Llk/chUWAM5cul/Ya8jYAZErNuOLxXC3ypwECwQT3Ci3GxJwGNfD36SmRJ8/NN0jHGYh
         Bs0mEEkqwgtiAONikICnorJZTC6coypJIAZykGbRSwDJOCffsOYl/R+M6GQExnrWpZ3K
         yvSGTE6WFoRuI55B6B014myzXWCUYKQ6vzXLtbLW8t5WXchucS6ydRBO7zObSN7jTClM
         SarA==
X-Forwarded-Encrypted: i=1; AL+hErG+/+bHMK4SqJO7MieSWw03+kM5RRMSFToOZSMbXOH9yHUHcZ/FahfRMgPqiPrJZGNmWuYd7re11E+YM48k@vger.kernel.org
X-Gm-Message-State: AB4q+uFy9Zp+l1t2vWmJsMpiKMJahKdvDCG2MdCaELvtvDw67bcL8acM
	7JjZx0etsa1flKPE324u1B8UuaIzYhKlQfLVFvo5cBjLjp6N6A+Q93VM
X-Gm-Gg: AZFdTZeCaOaVVGunn70nWKUi4HgXtmlaiUEN7H00eFnuIIyOHTujfpE9q4ErIIF/c9u
	eJmIQYgHVZPbxyfmp020odW9ez8NGVXp1LcHLSMfCSZonqBd1xgMa0Q1RVvp60F4T0FCZe2fpl3
	A7DkZ75C+y+B0dRFFAPLiojqeQQqRcXTqPx2bwW77Nhw00FFZjaBVyw/xm4Fy9ujUXB4p1x+fB+
	V5QCAhV0fiNVK1DvYXu4kzBFHmOMQC4xdpJzBlRYshS0ZmET07zzitbRqOSYWB7EkLLcq8qTPFl
	55KNX+xiUOfupyYiDBsisxspiIUAP7SDU5RSwfs6rTBGjAfCKWgoGab1qaTkJ/T14+/4I0Q51Xp
	H5flCfL5raBJEt5PLEJ2J0ycLnlkgMYEDnPD1NnhZkacpediiLV4Ce0mHs2raKlEjz9gD8CeuQf
	QFPlO3DbDH9noGqUOtjLajA+nUENVkeHxpsca/9c0zsUT+rgZFtK7Ug7vrTiv3Mo/xBRMDxvHQM
	55OauQm8DVZEH4V/HiIx/Yth4AaNkxdRu8yQ6+huihMfGgE2hRE6Y2/jvpvRHJ/lN4/Gj+RZ/eJ
	FxAykZ0Az+1RivPO1hISYh0JZfBXc96kbxD01J/2o19tM7vXZv3eUdM1gIcf+HsqZ1Is0XAIWW/
	C5xKTVTZWXCEGxfDBGV7+XaVoHFiJhbC9q+zxHi/7n0EWcQQehviAhgVb5MLSi8iEE18Qxwcdq6
	WjHKTIyXxS3Fm1j4LmPZtcC/8/OYB2vnG/Mit84F6f9ZjCWY/urppg
X-Received: by 2002:a05:6820:60a:b0:71a:e9b1:65e3 with SMTP id 006d021491bc7-73ac78caa26mr16380544eaf.81.1798469581944;
        Mon, 28 Dec 2026 06:53:01 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm17828645fac.11.2026.12.28.06.53.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:53:01 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
Date: Mon, 28 Dec 2026 09:52:29 -0500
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
Subject: Re: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
Content-Language: en-US
In-Reply-To: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

Thanks for building on my patch, and for the clear explanations.

I have a fix for the send side of the same driver that I have not posted
yet. On a Samsung Galaxy S5 (MSM8974Pro), the RPM sometimes stops
answering during boot, because __qcom_smd_send() moves head after the
header, before the data is written. My change writes the whole packet,
then a wmb(), then updates head once.

It touches the lines next to the fTAIL one that patch 2 removes, so it
will conflict, but it does not fix the same problem. I plan to post it in
February and will rebase it on your series.

I can also try your series on the S5. I can't test GPS there, but patch 2
changes the handshake for the RPM channel too, so I would run repeated
reboots with it. I will reply with the results.

Best regards,
Olivier
