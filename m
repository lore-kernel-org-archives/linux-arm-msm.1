Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.36.140.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011307;
	b=3n+QLDyfUv0tl7Uk1bc9Ksep+siFnkmaqRrmidrcjD7fRuCgWgr/ZgcTceFq4nLZjaua
	 PBVtpYUZwi1KB2YdJiogjEXoX5LAriwm2zYomYtAjBsdHHaXW+0tNPS6hAtfLnDpV39d2
	 GZsO3uelzlbT2lYe0RwjIUqOfLUPE6BL3crK9yi+xm9FTToWMfaFGEfavqdIZPeUj365U
	 G2xB2ETQdgAJxsjgbFriJvCybPLvHlwLKDNY8RQd5NTMX/xhQvZQfgswToS+3+5PpN6RA
	 381ov1YDf0n/N2a0nhure8+0w9r1GmgP03MtVPYD73IhnNnNblkCJSTxEMiu4BtFvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011307;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=92iV8zO6GaAJ1U0QN0tKoBAa3Fj9aWvH4KKNeQUZwNI=;
	b=DvkhYiqgD5nKf0q4jlplu1XSz7HKzyiS9POoE67OFyQFeGx/WxgrSbKOOM/4y5UM0SYu
	 OmuvllG85c49hWEHXS2lcCJuQbl6qh3o+gsejEPMeYaneCfyRc93Cug9yTp4T36hLpzmL
	 zZrvp+sTS0vW26g63z0KDY2QD5JerIwYKKAiUmPDGY4kssCrEcEQQrTvdMe7qJuUwr+7G
	 SQAMBfneODS+yPtd/3Lfjj7jMBeuzA1ubKlGL2+SmG0CNXdgQyeaa4MO1ZbpUI5ZOiDl1
	 ci/bBbQD8wQHz+cq2fzlyD9m26Dg5xAr/MJUy+SKnM7kGX8QwmDAu0QnCuwgFpSKAGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rapaille.org;
	spf=pass smtp.mailfrom=rapaille.org;
	dkim=pass header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=P0wtuGCZ;
	arc=none smtp.remote-ip=54.36.140.183
Received: from 8.mo533.mail-out.ovh.net (8.mo533.mail-out.ovh.net [54.36.140.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E17606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rapaille.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rapaille.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=P0wtuGCZ
Received: from director4.derp.mail-out.ovh.net (director4.derp.mail-out.ovh.net [79.137.60.37])
	by mo533.mail-out.ovh.net (Postfix) with ESMTPS id 4jvP0M1vJ5z605s;
	Wed, 23 Dec 2026 07:34:59 +0000 (UTC)
Received: from director4.derp.mail-out.ovh.net (director4.derp.mail-out.ovh.net. [127.0.0.1])
        by director4.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <abelvesa@kernel.org>; Wed, 23 Dec 2026 07:34:59 +0000 (UTC)
Received: from mta7.priv.ovhmail-u5.ea.mail.ovh.net (unknown [10.109.231.85])
	by director4.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jvP0M0xLMz21LC;
	Wed, 23 Dec 2026 07:34:59 +0000 (UTC)
Received: from rapaille.org (unknown [10.1.6.1])
	(Authenticated sender: alexandre@rapaille.org)
	by mta7.priv.ovhmail-u5.ea.mail.ovh.net (Postfix) with ESMTPSA id 7942F1FE30ED;
	Wed, 23 Dec 2026 07:34:58 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-100R003cca6d0d1-c1a7-4f57-8f2f-18e66e27fce7,
                    82BB309BF8BC57A3F30C8689C060817D1C15B998) smtp.auth=alexandre@rapaille.org
X-OVh-ClientIp:178.51.216.95
From: Alexandre Rapaille <alexandre@rapaille.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	Alexandre Rapaille <alexandre@rapaille.org>
Subject: Re: [PATCH 02/14] cpufreq: qcom-cpufreq-hw: report the applied frequency on OSM platforms
Date: Wed, 23 Dec 2026 08:34:46 +0100
Message-ID: <20261223073446.933754-1-alexandre@rapaille.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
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
x-ovh-tracer-id: 8764849301561147756
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGvryYBvKwMHi/3iuLe465yYn7tOwtWJfQE5A9FReGG39pFOFUu9+DTmBH0ccQ2usv5/P3nRUQ1fg5NNY8sQBalQqS0/LgU0h1v9Zt4w0QGTfozMeVAcoyuy3AaEBWRTcS8Tx/5GPDE8vfgJvZW+phsyC8ua0kkpukcvVcxr6CLXE9ASZaMHrmZfmAG1d/h5ETBRUSn3mWR8IIgy77YimlJpvmhPN91BD1Nas/CcC3G/AuE8NVf4gg3tXnVhb36glJ9pA3cxkc8Q7znn3MktaKHx161qkXh41I1mji7DiGxJZmbJxUXv7pl9kcMFjDVZpparBnjuF99yluUfDJOpXhJrepOe4PVcwWrWQVmjjAUFm0GMJWrdefmezXfGebVGt73LbRJNlq1MyJ9KvIs3kkbEOjXmUDuliKbPljlF6LTKltMpUKLEBUKfheCX0EZQXRCFyOmy7H48LQxGRE3S4HjE3htU3IS8XBSbNHrFwE5nasNGV+wJOmLXkw/OR8z0VB1b5RG6h8J5LPrE3GG6NYnRUQvaIwXFeXdCP9SX1Yofl5OgQs3jSoG31O9sZOOwipm/A8MrRQOUdDU/zU5MOheCAaZNT1D64hRERE6ZyfEtlAalw6s1Vw6M78FvDog3IEYrwuER19/TY1cLZ0PPPx1HqVl+sjBOFEt4yMgPI6epQ
DKIM-Signature: a=rsa-sha256; bh=92iV8zO6GaAJ1U0QN0tKoBAa3Fj9aWvH4KKNeQUZwNI=;
 c=relaxed/relaxed; d=rapaille.org; h=From; s=ovhmo349621-selector1;
 t=1798011299; v=1;
 b=P0wtuGCZCRiXDI6Puu6wetXfDYEGb30xTJGae+bO8MzNbxjm3kH94cFOx5RJb9G1CEu8aIm1
 iFU0g7wZp15YpJGrsvBhECuRQnnL13iufdBKYeFUeg2hAA9MIcOuTjh3D3BERkFxAybqHRWwiEz
 6Zs9rLshZbXp5TAr8vT7pMRNNROc139k4bx5KCSQK69/WbocSEjlpnqU9SgGpJu8GKIIT8K50eK
 YYZU1pIPIJbdqGA0FYbYcZ5/RXu18eXZWJ+gBN/35Skxt0FD0jFWo1Ty0p+HtYuj0k+YymlTmXt
 MmVUmWwGPpHywKaWG16tx0l4SYjd4obbWrQqc22VJLBig==

Hi Dmitry,

On 12/23/2026, Dmitry Baryshkov wrote:
> Bits 23:16 of register 0x700 hold the L value OSM applies: the request,
> capped by the active limits. On SDM845, QCM2290 and SM8150 it follows
> the requested frequency and the LMh throttling. Report it instead.

I tested patches 1-7 on an Arduino UNO Q (QCM2290), on next-20261215.

Without them, cpuinfo_cur_freq reads 2995200 at every OPP. With them, it
matches the requested frequency at all 9 OPPs, and so does the CPU clock.

I also lowered the LMh thresholds to about 42 C and loaded all 4 CPUs.
With 2016000 requested, the reported frequency drops, down to 1420800,
and goes back to 2016000 once the load stops.

This SoC lists no boost frequencies, so the boost patches were not
exercised.

Tested-by: Alexandre Rapaille <alexandre@rapaille.org> # Arduino UNO Q

Thanks,
Alexandre
