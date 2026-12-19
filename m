Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711602;
	b=skF+KZJpRrP5T80x1dfx2r5aZSyp2RTlfBviqGwn3HFZXzIolH+5cnNowXX4CdTT1Gjm
	 I75zcrZ4VsBSpf8ZoxHcklAnekmXuSGthkGkRTfR3lFD8mmhPpO/sSTrKf7YzcYrKi7ie
	 juNfXj52ww2F95//KMnu0hQsA89gJKsTenv5DEb+qD/m3zGyjkonSE8dTGTnQS8iYtKKd
	 2whEw1BEB5ljwijQtrIRuFGbMN0WO/UK6U19opxg8Q7x5m+4mnOSKK0talbmFQ23K55Xo
	 7foj6Jk2RPFH3TaGvnm2HVfRDt9GUtYNJZpMwojemsTNqY0VtoV0MFnO5PHaExtL80g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
	b=w5Pu2usRy7os9KNwyC4eK85gnUG8DN7+2qjShBbTv1ylOP4SsAmp5CGYvMcpk+JAfKWk
	 Ab1Oz2xzQ+5/7RPSFIJidq5jW1fi5d02qsBdUR7Ej5kpds2uetJfaBCg9WxfbGsb2acXl
	 10Yzzxzs10ythgnBkcXNpbZl4vFQXVfkjTfXCLBnVpSHXrNv3L0bY2Ugitdoz8cCPzSeD
	 ejQLvLDJ5ykSOHOtFR/HtSvJutMrC/VMLIEkirKpOdHjCwuZuhfUiuyB4KpdZRLbtaDT5
	 8Y4zl9jKJSQWTiRkaLel5dHiqZDUc0n+srib5hbqKsfPLl6JdpHRvEwKGPE3sFPX2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E+TqxcY0;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7916E606A333
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 20:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7916E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E+TqxcY0
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b028238edfso4375821fa.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 12:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797711600; x=1798316400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
        b=E+TqxcY0LUCGH7QxPGLVPjMP7CBsrbFzBbSHMRk5TZiwPdNLIsW4FGoAdd/oG1z7pF
         H3sE4mULqOolXTkLRv84SGmmVblNAxt+sZ2yjyHL2jp0Uf5qMNuZmRTg3xkPhw2CHoSc
         HvhEo4iidduYYQZ+JTF9D2pK3fiZiFR5EeFgpNNUTxFPdkNXZuEDl5M2fV/0+bAMhG+q
         149fnmqwu4Z0iF/DUKzLUKzPCU4eEBd9+sN89ntnETxJo/3NREneM+0pxHsH7gwsJ92y
         mj6NDVJ0/FMcPlFwrjO+h3mfBY2EVPsqYz5x4InNkfvL+Q+KzVxDZlfyfeCWArT3GPUn
         AtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711600; x=1798316400;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
        b=oDHdU2P27UnPUFDJslY2cAKdFPfvA7ZRUenhso57ev6hsyPUYpFzuaOE2CIYbMUlqt
         MBZeVE71YasiciI/TBoAdW5fY2v94zBsKd+c6+YFRFgyR5EP5yyAxr/Pgx/U3T/wEUAR
         GfvFdDKlmBi62437r6Tu+bzhZJDjSp4J7LE43X76ZObDT2m/cvn7YWbWvPZmkyCNDgcn
         Jx6mqklsJUWntsH2I2FZxiqiw1Exm7rKIFey7wFTEpg192nYgnP7XyPFG7TfqZl8OesY
         tebB2EhB6a86XrPjz0Dv4iWlWULMFi4CX4dLNmZckqEev9oo9CnEGJIa87rner7Z8bc5
         AW1g==
X-Forwarded-Encrypted: i=1; AL+hErHIXVxkEuEkObaYiKZ49PzfpPxWNM6Jx/JMO5X0Pg8nNLF8uWf7zfKYmLQCd6lA4k74qz72wBFrFJiyVEsg@vger.kernel.org
X-Gm-Message-State: AB4q+uFIrHd5ms0nbdC5wcfLfVGeenTllOefVrNc0+opOaZfD18yMR9P
	aXFEHYyXtujPJxp3qApKl9ngX1HXXZTE459ezgmGnQT0u+Lbrvn1ps2cPHplEmqsqho=
X-Gm-Gg: AZFdTZeGM+++6stteIHYnnBuN1wBUw+qktb+J7nsHux+9pP56xyr7t9HomIBJ7eyiSv
	tKsXSiuAXqIazSia8FPq4EbFlRaEz4g+jrRXtnDL7nogclAbf/160vd17g8AD9DaOHT45DIzxsi
	GeUXyTvSo3UIvK/dXkUPT8dgvDGLxnHyJ5Vte4eMsdkl3G0kwnD0VRCjTVQTKF+CUmiXTuARsS9
	nAl5cYoGIRkgOr8ou83+nq6uojdM4nB87WIU9+CTRPQFp3lQ/pxNi62kwWHfP0ng+TWnY04u3lQ
	2ZFPvV7PP1ga9cjnEsNcSLReEK7FwxN5PeVNI3USyKdPCGuH5nZiXJtzIn5kYsI2NBX7/l5glBZ
	oRQKrqZyl0pVyb1iwtSQ+RLfGvSFY99ZwjiMRQCycPcnpL1cH+su9DWUrjJIujQnjBupoluPmic
	O6MUMaCa3ZPrpBbBVaFTQHlwnUMMcanIwQjJRyi7QeUYKRjsPVLrK49nwFsGT9z14gnn440Fc/K
	16yPwKGDRHLnyLEzy20+zDMnn9kkApvVL84FmNBfVKW4YfpHhkw91q4zIfurwkksjlZpBkNU1ZZ
	d6wPf/GNwpb7sp5fjbe1NuonDvY3ukBC8yxS1vqwq6xfdRkaIOsLPCPEh49DmGYJtPLy8JixwUg
	2uXHGQtHipbN8hzJnc9JPru3GhTwR
X-Received: by 2002:a05:6512:86dc:b0:5c5:834b:9044 with SMTP id 2adb3069b0e04-5c5834b9331mr455036e87.2.1797711599922;
        Sat, 19 Dec 2026 12:19:59 -0800 (PST)
Received: from [192.168.1.102] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0922fsm533023e87.48.2026.12.19.12.19.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 12:19:59 -0800 (PST)
Message-ID: <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
Date: Sat, 19 Dec 2026 22:19:44 +0200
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
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:16, Tyler Baker wrote:
> On Tue, Dec 15, 2026, Nihal Kumar Gupta wrote:
>> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
>> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
> 
> The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
> It sits on QUP i2c9 (gpio4/gpio5).
> 
>> +&cci0_i2c1 {
>> +	camera@10 {
> 
> This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
> strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
> pinctrl-hawi does not describe yet:
> 
> https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com
> 
> With both, the sensor probes and streams RAW10 4096x3072 on
> next-20261218.
> 
>> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> 
> Outside streaming, runtime resume of the sensor fails with MCLK2
> stuck off. The MCLK branches need TITAN_TOP powered, but the
> cambistmclkcc node only votes for MMCX and MX. Should it also take
> the camcc TITAN_TOP GDSC as a power domain?
> 

This is a well known problem, the working solutions has been already
presented with no further progress or discussion:

https://lore.kernel.org/linux-clk/20260331140142.892579-1-vladimir.zapolskiy@linaro.org/

Like in the series add ".cc_gdsc = &cam_cc_titan_top_gdsc," to the wanted
camera clock controller.

-- 
Best wishes,
Vladimir
