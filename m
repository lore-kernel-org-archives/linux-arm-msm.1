Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304566;
	b=MW8JJ41QBzRiZqJ9SPS5Og3YzFp8bHq+sjArXu/qhtM2kCHHq210aR9n4SRGX3/GcCED
	 rZmZwXEiM+HfTJc0MikXpRiafp8qDjZ5Pmf/wxTjT/GLocSifL3KWe7hE5cMyyZRdCkBj
	 NlbVHWFCXZffq7kfxcRlRs6YeKPZPuH5hCmylirIE6uNcChO93xkSGCubY5ViIpZRxhl1
	 fYau2YoObSxHpXdmKyLmmtXn6JYKsSeMWWFLwFnM/ZPR+X3OwGaxk+gNRGtx6M+kDC9NV
	 75nGt/Y+Vp7GpujjI4dLmlpOtlXhZlF2gd2rNeHOVnYFf0La4XLzbnLfrVU/8cMGD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
	b=5Wn6MpWxBlkV9cNfvZOD6O8HS8YOGQXevag0kRAVPlGcxEionwIl1cMwluZuPf1tP/tl
	 0zsa6Sz1mmr4MpunDT83Qhf/DQuCY+RImWW3+7PFHF0B9QYrT/LeyhpwsHx14wcpmf5yg
	 o20AY8Cu82RX4DeNzVHoiUcfSTnZ0AbJtuBfvSCdM51xYknbKowWltSiCKWNiL6j+xLNu
	 JheWFdVm5IZZyedw/UVjVcslgk2dgqXjMHi8zG1Az5yuXquhRye02XrBmbYyYuK3iM6nV
	 ElIhnpJ8m7sV3tmPIhZst6O5uIHXlfZkZ3GvxmakY2nykWCQ4opCe+wo6H8V5hxuBaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZhZAsNo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92064606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92064606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZhZAsNo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG6vj3103025
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:29:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=; b=XkSMNaMzFZw2gWuI
	SHk/01Dstz7rwtNj0ruJmGk1H8C+XvrYwQv0Jc0x5w8nP3kh2Mo1+J8si34L3S/C
	mgOfxkFa//zAoV7zII9LiWEShSKf4h5VdsLLpnmXD3564dD6T4+WSg1Bc2UbdJNR
	MDfJodqT1IgLaguR527OV7sY/02nW3Ftq2JfTBXOqIRvnAxAoZd+0UF+6OhFmPox
	BC7cdb6v5HO9BUa/Xx1GzHkRZ3RZSsGBG+Mqyt01xUj/qxiIPAmMaOpeVNfdBjP5
	5JT/DZ9bObuHNTQsK0Q5q88JmmywroGbj98wC8MQS0pXOZnzHmQGhyNJn0Tc74CW
	SSR4qQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga00g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:29:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so29919981cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304564; x=1796909364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=QZhZAsNoQR0ohFbsgGxFZVSMuP19m3NoSVz6hoVf3Z6BlQCZJjoSBvT0dzGS6Zmexv
         5P61PLLZ35xChfdAsSpQq4N15LZ0QP+Z6q+GHVuypgUeVYKIgp+jWCYYRL1BAmhL0K0j
         tCTDjMypuVhdNj67TZ7+THBX/YwN6YOSdKlQ8nMJZPR6u0N5jkjrs2QiZV18jABPse+E
         hSyTe0YBd37Dh0yocWznT+f+vV6s3jN6acr+BqZA1VTn3QfEMarWWYdN+hGydjtGE0b8
         nElT2CPpXU5FXCFHlEePe0b2J4/xZcjlGB5Lq+kXHAskVmWgcRmLPItT30Um6Xr/mfwd
         QfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304564; x=1796909364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=Tmb+IYKmja9RGyta+ETNEb9j1Ycl3JTkG4CXGqHSwypuVfyXkKs5uDsPCOjTGnKZuB
         e8QoO4z0St/7XDxoEOaTjrqK2+30H/DVftW9QI3MpYW0DPL2VFPalY3GorGPyG22DsV0
         JI3V8+HJwxQiewzswwnvjk6zvY3K22xewsCDUweYFymof2ZZgjB2tt+ZusDdrB2t1j68
         d6eIuxykGd5W7AZ/4dhj7q0KDYR0euCXfqhCI9ooShjuzAoQjmw5XnXKwwpa0rzNVYoB
         jxNSOcjeS2aJpAay2F8EuxTVJF089lW+TedkJySn4v7/GqRAMj2hVCFf5QDwIslrfQYC
         LusQ==
X-Forwarded-Encrypted: i=1; AL+hErEp2En0Sh215tF5imPABqqNtIzjLj5u9eHbkfRlGX0OgpuEg0XgRaYWvz7Fj3CZ15GbUKewmN6dEGThYXMP@vger.kernel.org
X-Gm-Message-State: APuU4Z8mtOnbg+FpxBp+RrAOQe9g6zWHeHuH9X6gbZZMCk2cbE5AJIUg
	HH80T1sNNogFqG7dcCmO4AvFHbFp8WkKcPYf+zXX7bN73QQ8g5xdFqQ13PxSPSibA8gCnK5xrob
	CBaBNoQm5bWugZDM/0Ju8iq8vn8kbZQDVOmNkJZHHPYy7kX36ZgnFuLu/5fxwpBozmbzj
X-Gm-Gg: AZFdTZcKDLawrAv7qvl1ZPbj6pZkGC41RP4kYNMbXwWrfZzR81DDWvDOzDNwN72DzSm
	7ycpEfbmzAiA0wh44kDs6gVxQrI4Ia796QcTpNLohMODaJHjfviagMzQHz/j7A5PkmTV3qTFJtk
	roZVHS7JKcs7VR0Nim8Zq/L7kCwTJjhXRS9aXLaD+AwB2fs9RPXRtDSkxWgIFCbvqDJLS70Gvxo
	JmPCZD57XeTbOsoqIShx0Y3F4DINTQx/5zMiGmlzTIIdZDJ+pGtTaHRTEo/THLU1yTbXtuTha1G
	mk/5wS2vqKeofPUI4/PcZJtkuQyAMVuk6qMdmAqSdyaRzd9gyDOITex+X/R8ERVpw5bKQBNWWi/
	FB8//4hnOxRptKnfJRyIz2M/sGvE445C6AfGgJWaqiYZkT6QMUHVsGstAdNpyaKTn09FN7g==
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27965971cf.2.1796304563703;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27965421cf.2.1796304563140;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:22 -0800 (PST)
Message-ID: <52937431-7806-4372-961d-2c67a662eeea@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:18 +0100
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
Subject: Re: [PATCH v27 07/10] arm64: dts: qcom: Add psci reboot-modes for
 kodiak boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: sP8u3OMarI-I-rXFUhptdO41zWiAxU3y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX4MJydKTLP/tx
 6xZ9y4YEINFdHQzupdz2XYzyTBUzByP/jnhA9feJ9X8+t0Jnz+J3Bu2bigHcIhiBcHZ3OR5oqW7
 Q94X4tQdF776amWSReDBBAm2cZ5hmlZ9NxdISSfTSokSl4wBVXXD38vaaeewIds1TLlMmGbSQhp
 rAX5Tp0Y3+c747CP/8XUTp3qukMcZGUDtaixmSWMTLAx7h/GaVDXNf55kwPvE6oNlrB6dX7zYfn
 Y0KxB/3axre+i7J1c9PPbfTTXwKk9uHddJnbBqzK0/tfaFBUJEhCAjBDhGmykOdpi21tTUi+4eX
 wgdDd9zNtIy0O3b68Es/CteoFrgEpLTngyWjtuVNVmkrDsQV1cg7LgTlPQlNh7M9HYlUQxh4j0L
 xwryEAWPXR5ffR1Pu6TYxCxYMozibT0JqbfI0gVL/6+3yTE2YGV4l0YrEKToUOsKh6I+3qPV0ev
 oGc2+8gKrS6s+uUcD9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX5U49uHcidx06
 Grf35rMkiNYM4aMJ4p9dkamjAkm18f1YhTqAciKA7+Z4FcdQ+8dugPEtmjsN+6el9fK51ibQl8P
 KhXuHP3DDljO4MRcT8UxPOylJdKOYhg=
X-Proofpoint-GUID: sP8u3OMarI-I-rXFUhptdO41zWiAxU3y
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b116eb4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcm6490-idp and qcs6490-rb3gen2
> for use by the psci-reboot-mode driver.
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent and not available across
> all kodiak based boards.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
