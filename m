Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797285620;
	b=uPY+zb1zrpqi3CSXj+4mvUV3kbAkwM3poCJ6bNQ/ZfdyacEMdLUja7byyiMzYIl6L5d1
	 BWl2jxNGneoTZerl9vCjG2AFI5CDizHAK5FZJMJj0+Io8szeIqXx1aiOpTVRd9ilqeRR+
	 RhODk/lo18gOeZwldTsa9k7PvUplBmZTcSbRVvbNEGcvTwQOa+fXytHWOZ/PkQClm00fW
	 iD+xxSDbtCLI0NUwg8L0Uulbxb8Mfp0Gf6i3h82MD+mXXYvOt2fxuPxxRrtQ7RWhIL22j
	 1hvPs4615mU9L26tSdAB/mSZwn+eu6Gb7C2g6OCMSZdrjCB6UqsjUgzdoLNgslvqMQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
	b=dwUyXZhCp2UgvXu7+dx3m9MVdCGCGITxYsM8121XUfTFbFhz7sTECUGk7Zwd/O0jql5X
	 1XpumUt8LE0VP7GXcGhQvGyuAUxV7yvXbQYyyt7a4JURxKbL3O1nV0JlVp0ZaXVDcUqGx
	 V2mvFj0OtwEKw4SuSz14HDhB3OaTiSNTqT4C8atYQTWht0+AX2hjg25k30eMRBBr1g+xE
	 9nEhi1q+FebESU2dSwAfDcyKz/+Lwdyu3oeA+nJMM9PUV5zt59Aw4/G4qVNSXhZGi7NVs
	 sWNQ30PISNEiYrectPVIL7UG9QoWnek2eYTwsSToc5eU6N51Mw9y5LyLViFpIV4C9pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FKo/BNip";
	arc=fail smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677BE606A321
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 22:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677BE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKo/BNip
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so1403881fa.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:00:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285619; cv=none;
        d=google.com; s=arc-20260327;
        b=ESJ4jjy6uZisD+Kf7dPmRo8e8pgclIZvEoiNp9uJCZF5Yy72oamLBHmnm8Ic0tA3JJ
         CLiImV3go+kN7U4/GHfz/SMdob746I5Q68/YdTryawS3uM/lTOBFwTS/jOJD/xe0iytS
         FHSEpPbzQesAxXRa+3NR8/yUVUcHZQWwTiNDTv1P84+P/4f884zbOYR0Gaq2APpb4z/h
         SeQZLQY1++RhXx60N7Ab6Re0rKKhQRlghEUJVv44CnJa3H2odC/me3pF9t+fHen12VMN
         Tjygr2MHhVSzdoPZFVYGAveBcIXjJpoWeFtLfzOE3zgSjEergvC15mreCSmoMSRW4LXv
         gDXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        fh=CUnP32Q1haeq6DTqkrf6uA2pJYpJn+u08W++00aqT9A=;
        b=cEFmksuOyM9O5s/F3xrQhqb2rxpk+7+7DkqjhzVdCQwbOZDPaIDFVHRo0K8A48Os1C
         7FbmB/yTVDwdzBn6SaMldNOBYNnB8sC2XZv0Mj/1WZhj/T88cM13k2c1slCMptdWj54d
         IuLozwdG20ke0USSlT5pMQ2x3PaI7KmGVybO4ldY8ciG/8pjcICLEWwxp+mVLFWaOnHB
         Srfb69z9/lygN3sza8EVNfnRuwmG1cUG70B9n1yiMWRBLUAP9Neuu3CgarZfzdiIBrEg
         /rz0226fFmMBAnOvWawGHJbWANp5hdvWyOhhPy9DB7yA8jOUQWr5C2+CiUKikvHrVe5p
         WEVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285619; x=1797890419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        b=FKo/BNipuSqUW9LMD9xDFUuXdF2eVTmhadXOkpbxfG2s/FpC9rNE4mWuIpCnUcH6Ur
         L2chWWtqnezGai0BdBSE6BH95QWs4IQGDIOUvOkFI0O+4zLk78L1XgHRp5yWPMkoTAUA
         6cxHGRNFWH13DULkwdD4fF9UenNvSJWYRxkYz0VbOwVtMukap/0uzI5A9V0S+POscxrx
         7pq4CIMIT/a8TrdRTMCudtW3BFPSC22VLgS0yJclQoc5rYW49PMRYwj5rJChhCvZIhrv
         HTWDoMWZDRHmvIVT4J93msAEW2M9dIDkcFCaL9JwDFap2ZdTa0qan/mLaaJ6KU01EIcv
         g8hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285619; x=1797890419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        b=qtKqnrMoXvdea91RmwGQMY148F4xLD2EyWjtu7/yz492d7aNs3aKi5KPIfr1s+xEPa
         nH8XSBg+xD3ba3psPoGTT0Sf7rOj7+vngPFixglGZXitzSkAFoaNd+5iZAXtsJxcNMOl
         2Eka2LNhVAXgPU/4YVCzkYYw3v7AyYo+Q8QdXJCLauDx8AGEzE6NEOttyGSr2J+FNbvP
         OOv/P0iExHcDMH8pC0rmtDrGFKRR9vVajS26gRZcWpWHm0sS9wSVPuzuLPGDNeRqt5D5
         Dhbg5TMNHwUGLI5GGz4nRYvAvyTSMUT9Xt8hT3uDijsmoZiwgedVYOQtnAhmWcuijE0z
         vv+Q==
X-Forwarded-Encrypted: i=1; AL+hErGvFOjd17e3Jcho6Nmi/HTYc9T5Kr0e9FoXjAmrqJ8dGLanpDhYSRXJoS7M/Zg/qWkiv1jsNvrg/pMMopqo@vger.kernel.org
X-Gm-Message-State: AB4q+uGR2mIIF43nLdRNOnuI1s4SJKUZOdx3hWmY2w3CPJI58Cm50pUf
	sCLzqs5X7P7wRX0T7ILDBw6fe4anR5nkXlrB3PfLAKilZdyw5+83qFIpBbr/qnU0SEsT+bDrVrR
	ncoT81CdCKyGhJwBsokaO2FG0CO5in+U=
X-Gm-Gg: AZFdTZcs2DESMu1UEuANINUJpKwWMXn8F2VRzDIJqckBo0lG+15nLxsziAb3aZXjmye
	3f8XnaAclb1Rb2ubnhTycxegzV0X/xLSmfcYPRTnB95wrwcvLTJmNueKiqAaDHB/CofgV8YbaHu
	nNDUZ9xwexB/9qcqpp8JItk8dYYU8p+Y/nFIyQATkHpClN4mRUqMg4nwHU960sJr9MWf3nrhPdC
	CyByZIifHmlaA5x4qLZUkGv0BwbilB2rGn3Aq4sg0AUS8XjE2ntzdDKVMCllrGop1d2j+t4lV1F
	Nm2Pv8oOqPhl2DtrOfaYVUJjGIwfZOorRq1h+136lyOP3kpcvNdNMoZL+aXjIAAuz5/ZHh7vzJG
	fmGRtnD1AmjooxClBCnMrLP733p49Z3tVol5K9UPX2uK3KPInc0sg2O0KpucmzdsGg/Knx5WMXz
	y+sLdLKqrROQIXws5Im2PZ3/mBtgK6rISdunkAU1+ufRExMw/QO7zWolY2umkBg3Yqe9ZvDsqKn
	w==
X-Received: by 2002:a05:651c:a147:b0:3b0:277b:562f with SMTP id
 38308e7fff4ca-3b875e1ab57mr1360441fa.24.1797285618556; Mon, 14 Dec 2026
 14:00:18 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com> <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com> <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
In-Reply-To: <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 23:00:05 +0100
X-Gm-Features: Aa3M54qzBuS2mfzIQAi-wcaiIMR_baRnWzV8c4HI-rLqoBhHdcixKe864wyB1T0
Message-ID: <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Alex Elder <elder@ieee.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 8:51 AM, Alex Elder wrote:
> Shouldn't both of those regions be carved out of the adsp_mem region somehow?

Hi Alex,

I don't have a Primus board, so I can't tell how its ADSP firmware
uses that range. Given Konrad's note that gpu_mem shouldn't be deleted
there either, it looks more like Primus' adsp_mem is simply too large
than that the ADSP really uses those regions.

On the policy question, I don't know of a written rule; keeping the
regions defined so nothing else ends up there is the usual reasoning,
as you say. So unless Konrad prefers otherwise, I'll leave
sc8180x-primus.dts out of v5 and keep ipa_fw_mem defined in
sc8180x.dtsi.

Thanks,
Robert
