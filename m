Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656414;
	b=ip7+58u2flGK4hbbYUaotfJWMKpWKfmwcyC80XCwDt5O2WuSB65V9SlZySJAMkjU8qFR
	 yjxMeNFhzCixlLVDg8YgxGYS19odzmq8A1mzl8ST0eZbChHJfUMDKN4JXlJUHuOe/qW/b
	 NY4YLJPoE+DGubgg3hoGTYo/89ARYPkEzTfwTSFJo0a9iFJ6wL9pxc9IX47e8R4nsMozx
	 BMGdn7p4DiPUS/eZ5FsIKpaQVR/tLWVA/8F045cDNFoYZDXoma2TDMlQ6IAoRP0lfi2tV
	 ud6UOsQFiUHRFJ71xDh59tt96bXUoD0kZDPFLou6NrXCVSBTAMUs0c0bsVQ7ZE0EMvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F7Eu2D70XejY9OsUAcj76N2LAF3FKM0B/h4TZfuMZp4=;
	b=EaAQX/Gf0AlnmoZK8tJXt+u6pm78Jt39fjgVMGtIocPf8uu+x5ygi3gnicuFpJ8h1Dx+
	 /dUPraq5q8WMvSQVC5YpAOjPCHSZFTfUv2/tdvcnMsxrQstj1XFpLR9cEP1V2pE6jXICx
	 uz8Z1YUBPi85Ri/fueiwXnKXz2wMAzQ7LAYbEqqOeKHWGGazMq/ox2ATbETG3oPobvS/k
	 dG7lqd2LBmsY3rogxGhK+vYYC0bNu9Kt3Ecah4XqOPI84KJ1NB91EVBAFS3NRnGPIvaF/
	 1nvJN8O2ROLo778hzwP1KxO74x0ITr7dbagChZO95o424JwlMBm7jGu5SuXe/YCsW5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rz0nyps7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sj4dGr2h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81395606A332
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81395606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rz0nyps7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sj4dGr2h
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBCQ4162363
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:13:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F7Eu2D70XejY9OsUAcj76N2LAF3FKM0B/h4TZfuMZp4=; b=Rz0nyps7OZyBNvSP
	EZRN1eDdxOmsEWdflDVQIpBfcoyI3gkhi0AUy6IMkDZf7USt4AxeVHgxN8fz198u
	+svhtS2qzQWsS58g4v7CGGOt+3r4kHaJFSGJSnFm3DL12dcGqypOnG66bmM6dijC
	hQJPhHcwUq1+8/LI+Od3e5MiIDS4LNyfnUQx5B1G8l8afO6gHXWBJd5UMiqd3/d2
	qWGpOEf38bBenn+tIfTquznyeIooFodwltIjTUA7Z0NO6/ur+Iy7BVJMrpfizAq7
	TyCFGYXbAJ1XOu4hZ+Vtq4L5N5iTO8CdH8kmZnSLHQbiOyu9lh3iNv3vEKZahUIf
	X671pA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt192n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:13:26 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9906ce36960so58794241.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656405; x=1797261205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7Eu2D70XejY9OsUAcj76N2LAF3FKM0B/h4TZfuMZp4=;
        b=Sj4dGr2hT1mBrW46GnRTvpR03IgDSiOi/bgf5zYZh5BBc7xE4Dm0XVmPY3GMHRPrRw
         rhRdRNKM2GfP8D2lwPBuRRCrkDfYGRV4Y/xUsVdjsE7V9rpz+cPfhMs1BLlnPRu/p4EB
         abu+Yg28bleRr957ZPTy0RGmzVUNlnmXchoYIJCG5glQyjcE1OgQIdGClT2RRQFsTy5S
         dRPwEzi8lwD7n6Fvf6VFmPPiwFn0LPxjvQYsXfm3/RkrY4/x5MmMurDy/R9a6w1/6IOd
         NcuPXjnf0Bmxdj1AF89VSAl00lTpC3Q+UntrO+qAdW2XvcWxXwEiB+PL2C0qTSz8e4M0
         yQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656405; x=1797261205;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7Eu2D70XejY9OsUAcj76N2LAF3FKM0B/h4TZfuMZp4=;
        b=BxDensGuSZUb06/1qysccrGZX2M/XhmtumXTEK0S6dkw2y8eMyAuKlEdjHHzb0rq1r
         G70+mU/NESJdqf0Dvpcknj84zThcNSKf5uhdYY515o6jMnrR8FfsaIGP7VuhCR0FogKx
         0GW5YtJSJ4XiFbJRC4QYMIDo8Nx6k4fZ8IksqO7om5CPGJVEZN5HorjO9HnXfWxc9huF
         GEuFB+0i/uiDF2MN7913vA1ZjeTBvUx4+qFAS6bbP5w41uO3Cy3Elpz0864LXdCvSe5G
         E0WZICqgN/+JN9+fa6RE7qPQ2OwJMXAEt/CQzpNzXqJK0DWIsAXGvHR8625wfaHqaFlI
         J1iA==
X-Gm-Message-State: AB4q+uGJeN+QADPRTqa5NyxeQGR2S2Ce8IzVUSvSzsmjGZ0uIN2nJyCq
	IjFsraE5eenyV7q+zzyqng3i/+Q3gIBwZ7t/32vv2c32feOY2XhJPgpgQmhBiBhPnvgr96ttPWB
	S39P0wwo4ngs4dHnosV9BMuK7Rah3ntbLu4PaHdAV88GR1+GF0uqcwCh9U+IxhFyVi8hMm7ZNGa
	yo
X-Gm-Gg: AZFdTZf6CZ8/igJz8KWmxkf0B7zfMmz/VOfabXGRhBDU5SqhQ365uQsyJ8nESSddfTl
	tNjMAH/39KQ4xNHUsb4okdhWSKqAkCko3q7XijjKhHdPPuKYdAL4jRNo3pU00vMQUyGtu/70INw
	W26AP2g7UpAA35646kqF8IrZq1kOZeJM4ISy3yiN+oNWOg+SOy+O3TaaJc3QUAd6kerXIab3xpY
	/dNSdhyEVKjUliSFKJmz4evRg9I9UtM4zV8qAnaso8XbdGLYI3WVejTZU0uFV5xRY6ZvKw9fgAA
	bWZluilg6deAotCY491EDIcv83UpcpJywjxaNdbNC3cBRL9TPLxNlmkV1Jik+DvAmnz65PIjmet
	BNARpLDgpzbPaPB1IFct0pyCGrIf49Iiv/r2t+/UrpLVD/IAy+5nZCFJ7iFkzR3CPeYR3iQ==
X-Received: by 2002:a05:6123:400f:b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f02fda7fbcmr3322500e0c.4.1796656404652;
        Mon, 07 Dec 2026 07:13:24 -0800 (PST)
X-Received: by 2002:a05:6123:400f:b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f02fda7fbcmr3322433e0c.4.1796656404125;
        Mon, 07 Dec 2026 07:13:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b6f82sm432094566b.35.2026.12.07.07.13.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:13:23 -0800 (PST)
Message-ID: <eb63dfe9-fcee-452b-b41f-f9f0850b218b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:13:21 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe PCIe M.2 1620 LGA connector
To: manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX0TViIOfaUUav
 oHew6OTWfn5XwdUoRc56HOI3TQ9L3redn2WPjY1oLpviz+lK8oXkWYd7yDOmWwInCUh0eoX3BFE
 Xe8/YWoAkbZzI735gt22vy2fzsxgtCc=
X-Proofpoint-GUID: QYYW9eSmArLgAJW-OqLSnsEcYjiboF7V
X-Proofpoint-ORIG-GUID: QYYW9eSmArLgAJW-OqLSnsEcYjiboF7V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXy5SfPfwQHDnm
 49YkoWyQPGBcVmSV3moMKFqdECOil5k2w1+1jOSjfVHJOGS3y6BPh78F+BnqYFubSz5eIFFybV/
 ApJNBROMlGBbNwx25WW9nz+3MKoaSc9d3bG1nKYql/Wn21qRm9TRH+K/vuYeHXN6w+pSjV3owoO
 ZbRF6o0iP0GxVsnj1tStEgHGwnavPJlKG7rjvo2yQJzCYu5bq3fhkDAwuWql30DylJ4EzfX0kpI
 xA74t8I1XFUDnnA0oSQ5qrvlzwn61TfvAW8vF5DT+6KMgMKy6mHjrbrOnnVjl+4QtLapgt/iXGR
 INDA0o1L+agoGeypbXVJvstFKqpU30eZBcdBRkasdFXNdGHEBTmgeaIJcZ9JRVCZB1OVXfkqcxA
 iHpxL9Guym5QiVIFZ9SfTGrGL+iMianuLP4rYB96Pvks67SrGvn6hyz3ftfWYaHM2FdK39hs9p4
 m30S0gVmC7CQQkYHhmg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16cd16 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=bSY5WmiMFAF6B71_VwUA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070050

On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Lenovo Thinkpad T14s is found to have a soldered down version of M.2 1620
> LGA connector. Though, there is no 1620 LGA form factor defined in the M.2
> spec, it looks very similar to the M.2 Key M connector by supporting both
> WiFi and BT interfaces.
> 
> Hence, add the M.2 1620 LGA connector node with fallback to Key E.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---

[...]

>  &pcie4_port0 {
> +	compatible = "pciclass,0604";

This is set already

Konrad
