Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036526;
	b=vKJ62b/SRHvsRk35+a8JMIWDAgy87vBmNpaNjtj9bEeVU+piYG5VPyrYrv9IkbCKSQrL
	 mohUxQyVUR7XfvVoJY6clglKJMnTRBhu4BrtxgpWwNDy7eO0t3hpspp6/MdKXKgP3Qfag
	 kiBQ4iN8zxrfD1sfmhY7TEXpS0+ThGnVAFO0uuOTSD3c0C9dZb+3fwJfhCjCiloZmVjhh
	 o1ToHX7q/NQoHkWOAJn6PxfyyDhVeT+pp/zdAJV0j7ZX7gZzzr9w4AeQZrS10V3mx+qsf
	 CbKMZLf8/NOVeiIZhmmCayPCQ3/jMgqQd7ywLtqfDN+VZ4ojZKH/SXXHBl/dGndYpig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
	b=eOJPOwAXrknTV1389wFssQKNP43XlhWfHzcVxu+PI15uBM3mcl3UdkUInRK++FDfK6UK
	 Mt/GGJ1Hmh/m/f8jJJVJnUpT7FlzHbc5iMQS5aEZdVVdscWFPlsfNgFlFmv7El9njf6QO
	 +omm9woAv5FjvcSpnz36+1xwR/RHwYuy6dDLAPlLVUSWy68vARun524gmYRkNngFalg0O
	 R6ULxhvJNRBoUQnPa9XLZ36zevfuJqVVtlsP0vjwSS5p4zP1Ot0V9DtmjSrRNxS0sE6cd
	 H1cVS4o7CHJZE7Mk6AdZr4PAHG1M81JOywYs/sgmrVfUtPFvrdNhWmJidSecn81nT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gfB9hpyY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cU1v3A9e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7433E606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7433E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gfB9hpyY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cU1v3A9e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V4bX2004175
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=; b=gfB9hpyYyrnBJ21k
	/2W9/h5NqAxaXiyFiYPnPcwq2JdTr673u8qE0uXMCuYHAD3yn4nULbGRNdzvQGPI
	DlKEkfeznTn/tf6NqV9ze3unZJiBbzlmGaPTL0BEF9nLvnawek7obM3res0UzViE
	f0FcW8PaayLgGIRFgsYINNtV66oLe7q4BYFVfH4IR8w40xixhIJkp8ZJDK7l8hot
	SWGrMET66omYbs4VR1DO1BO39OycR/rWPua0O4ISgqcQE825Ajd0ZLJUklwmHE+b
	QGBvcAgRNLbmd5CMomYLMl0XugQV0QwwQh+LsYcNJRUaNUrRqAg36YjKmtDHwFhK
	y3Zrkg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h07d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:02:04 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so341005137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036523; x=1796641323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
        b=cU1v3A9ez2UIv1i0bpvZCqqEs85n2de7j2NHi83E/mOg8vBEdq/SV7CAysyQv9Ktsr
         pAcQR35vCHXjFnF8soxNIn2fv6rwZKjrp7LdcGgwbbvztYGBc13E7QAZ2Z90jatvFOZb
         g9PwkAyRBvF/UiK0QB7NmCnDMWkz1cJvzyBKhp6273JVWTS9KnaqMRrAp0gxo8eJXg0s
         aa3Nxo+beNOMY6yKK/QBNUD9tjdp6qnbnCeA93WZO99YuOyFXvQfDHLEhOlg0O9sU+aJ
         WRzufhRh8KLKvMoVRm1UP7faQ3BClW1gO9L8945fo8Od5OnE1SlUoEj44RtYa409zGuT
         jrOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036523; x=1796641323;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
        b=L8pDaMCYI5+KbTugQ6zm1o3+sOqUV6e7jm+G5AZHhnJuvPYxZlpDoZfkIPblcrvVUF
         JboybodfSD9Ya/ooU4+LJcK/hnKzGGBd6MRE5x4DVQQ2gpizZOKJZUFOoq80DZif1ElA
         UGJQigSb+gVpU3A8lM5QDADTzIUPSy7AugJV6mkZeCTaFYlsqfeGVVn2O0nLAhGNpUhX
         uoWzPH0uVZJkS20sqUAFJXJLJSgmB8qI4zIil9/2FKZDPANMm6sAYiietBwUSKZfRtMm
         NT3Xgs0Crw+QtguvJXwTJ5hHr20FVf3pKX8RhLCgC49xWISnFegKKat2mFzkHy8/6Rai
         0uNw==
X-Gm-Message-State: APuU4Z/TjcuJioHZukJDXvSvmn0nMAdgn2KlJ7P/cj2dfSzHd4OHyqir
	SlZQbVRZ4k96H++GibK5lqwDqVndLe4VSKbkBoxXoKpuWN4HxAiDnBjPm5JHXqWQfYHzt1NYj/X
	NVi4iu67WiGeNhJnalhLFkJdDPLii+QY8sR2Kr/fj9w+Elo1wo1zzrwUC6M/L2qvICNjf
X-Gm-Gg: AZFdTZe1SdDyDVm4DnajaUMPAAuZ6ITfMOl0X/Qvu1o+09ZfrA1svlpvP+x//v8y3l/
	EqRlxj31Uyb3Utviy+jGgSayJBtTP32loOZYoPD3jxZOViqdToMtuCMT4QUy2aimNfHwSzOF9dh
	q6RPKEgFMGCIfDTqNSmDlgmLaWQm4sQhUQ6yQdVICzTlUiWjrnfBjN9VLW/hvglS1CE6mHoYYJ+
	ueGuoIA4qQToopYVMIP4vh0gTobAXxn8e4UZds44wKZvrRgfkcOPaCuYakTNtr/Tt9o6ZdmprxF
	80ooh7ob8bO5sLw5M51uDY8Np8ylMvT5f70L81tX2bCUA8Hs7y0l8fXISGPuCy5UF+gv5LYi+wD
	A3NLqTCi23PUgokgEniarpY95GnjLpioG4djKIDt8Y6dI3IldfvUGiQsuSirEqKyEmM8TeEM=
X-Received: by 2002:a05:6122:25d0:b0:5ec:2394:ef94 with SMTP id 71dfb90a1353d-5ee8ad0fde5mr22261229e0c.0.1796036523308;
        Mon, 30 Nov 2026 03:02:03 -0800 (PST)
X-Received: by 2002:a05:6122:25d0:b0:5ec:2394:ef94 with SMTP id 71dfb90a1353d-5ee8ad0fde5mr22261170e0c.0.1796036522657;
        Mon, 30 Nov 2026 03:02:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1147210966b.19.2026.11.30.03.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:02:01 -0800 (PST)
Message-ID: <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:01:59 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: XwreSbCn4a4GEmNY3-72yq08Ct32GKON
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX6NiLG29dMLUM
 9G4TUe8ycQ3SqfPM8T+WA1iYxY8m9GSBtDrt6n8Qf83JiX2zGa0mbp5HPK2nQPLRPfgxNYTM6pR
 pkef++HNJi7tUKbXNHrlsPH590MC40c=
X-Proofpoint-GUID: XwreSbCn4a4GEmNY3-72yq08Ct32GKON
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d57ac cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=v3K7HLyMXAJWFF0juRgA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX7mrdf6OSNzBg
 vqWB+bSW4jPgEhvTSbKY/VpkPGdXq/4LdS3dCtF4/78FtDmG39tsnK7/SMvm6hqjo0kDZH5PhjM
 B+eqhftF/nXMjGZxSDXGmVdO8b61n2KFAJ5L5AyAkpWgQJ2ewsJ4PIoSOGFSAdquFFoLE9P9cLU
 2eCsr8zmCc0ZF6dzUTi+njKWQeGeDW06NIx8vnkOd5wPzZt5dGzQ/ANdx8GTxXizS2gTphQBeF6
 QozwVh/nRvdR/cwY21zmEsuVdia5wGbMgYdL/YmN6sh97VsSxm3SkGuiJdJ6ZRU/jZfXlHhKeDh
 UyS1T+MSFFafRkiAc5AF9RjKaL1S3KORRt4NfwrX9ouZOJLg6kgNmWsyJlBZhyfHB592IrNZNdd
 a6BBQMoixX5be4gnqxgce2B63V2qH5o4mUYN7l/2wJT/RCBnjfPd+FbYHEYvYWpnZPQ9t/OxOL8
 NLcuGT0jBPqF1s1qaqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300043

On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
> which includes a fuel gauge as one of its features. Enable GPI DMA and
> I2C controllers, add battery bindings and enable the interface PMIC fuel
> gauge.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC which
> includes a fuel gauge to measure battery state of charge. Add device
> tree bindings for their lithium-ion 4,500 and 5,000 mAh batteries
> respectfully, enable GPI DMA and I2C controllers and enable the SM5714
> fuel gauge.
> 
> Tested on Samsung Galaxy A72. The driver reports the same SoC and energy
> as on Android.
> 
> This patch depends on a currently unmerged series for SC7180 GPI DMA:
> https://lore.kernel.org/all/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com/
> ---
>  arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   |  4 +++
>  arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   |  4 +++
>  .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 38 ++++++++++++++++++++++
>  3 files changed, 46 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> index ecba5be8164e..cd58f1449290 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> @@ -15,6 +15,10 @@ / {
>  	qcom,board-id = <0x22 0x6>;
>  };
>  
> +&battery {
> +	charge-full-design-microamp-hours = <4500000>;

This binding:

Documentation/devicetree/bindings/power/supply/battery.yaml

accepts a million properties. Does your downstream tree give you
data for any of them?

Konrad
