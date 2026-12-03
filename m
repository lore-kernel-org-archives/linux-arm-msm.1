Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304582;
	b=OsyS0X2JSIaK8wST/9+DTTn3NgxiS9O55osttCYvaCFUmk2E5+BWgCDg4necW0/CpCFD
	 AxxsbmB8qHTcH/++A+5WHSVptjcpNkYZ9Cn3V4DRj8i/7vVL68a1wiyjUqRG0cwnS7Nyh
	 Thqal4L907BAdZCHLglaZU891zwL3q/RZZvXM0Yfv9B8wY58P6tWb+5r9OCRnsayNGCYG
	 2EQ6AuQ0p/ZOLQeXPmej7elAXUdkhyMrGb1gXidDw0QwRaWSpKR8+MXjp58yX4KsXGVO3
	 Z4mUvxzuWnBuZ6O04aBOgEBcm4e05v0TKjkpNEi5uMeI491fNLaHRVumezc/ZTF5QVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
	b=lkMt+avcs6TszQJcXlN/UPB6pPuqJW5hSRafQmLUfvyW6ZtC0ejYYSNNy5qV90SqxHqS
	 sjKQpFLT8t8PP9VbBhKhHuN0z7Bk9KBRSsWcIxhLLmKdv38TbYDb5emoP3CQEsSuccgLn
	 482UcwmGR8LAYYf4cL1bqp/utMVpQoq9p1qU7vxUMIh1wCsnAxF7qtnpdstK8rgzeRkcI
	 N/d2imUyvu/QBioMVU6Pq9olpkQQh7EjM/LYZwvzMU4OuE7/iDkFpm0V5SmKK4HBA8CDK
	 Z/7hUoqK9vZsi+if1uOohNlr8BWasoLAE0NX3z/M6ThQOl/POUddH6ZF8FVMASGDm0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/vDmpik";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D32606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D32606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/vDmpik
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG5Ok3103011
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=; b=oCCqpq0QsGz3xKua
	q/SxhGY1v2A1xirEsfFsVmI4FW/P+nNZXqm5IURshGwZ7IuQxfI6aZKs7hF3Apjr
	Gf60+1D32FwzoxZeCo0JRS12iTfuwP303tuLQRTjT+9CWfLkZOOSturpa32X3KJV
	06jzmdYnzU/su+HSb1DNiU+RBOMo3Okh5sfo0pv/tkjlcnjpLLpXMIvHN/cvwwea
	J8azB+/O6LEB5elHBJzr2GVq1MK94/jnG4FSBSVarS75qWL/LPetLqy+2xclNkZw
	oqw+ZJwIUrM9+d9frMGdNHUK14kVWjZ9tqdVIiojykx+CuVh5WxpdSmRUWRhPQhe
	S78wgQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga029-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:29:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7401e7a7so20074885a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304580; x=1796909380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=f/vDmpik4K95/eIdHzs3x7S5jFMhL+dUfI68YbI3k9ka5feQWc1a6A87INendA6pKD
         OUZ6Jb3wLVbBD53T8CHWnnripANS65it3ZLLTivVx/xtEl5gc3bm+N3GDku2L2BTSnB8
         jkyPpmmia23lMOMByIipupliKxTpTROnoHF83IBSH1swlLRzEFnVuxiEN1BekPT+YlaZ
         WabLGrgxXmDFDevtD22w/9+1HmlASeMo2yWZ9lKoaZI0PIJm2AL4ZYOq2UBQxIUMl4GA
         F/x0EEf9hr3i2mqoP89svcKZh7wS4UX6izHLcwKM95G/nPXH3aOh31QTV3e/WsaSb2Kt
         ze2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304580; x=1796909380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=bhXGcpPraXLpfmMqTzdfhgGwyFCtL+zWoOoITgmV6OC3SvmAaDgPNXDi9XEy+9aLf1
         aY4xgPg1RLCaE/q6ADdPLgKXZMFzQvxrT/L5XqCpR41eIj6hC/xrj1LR0lNMGXeTLjYy
         Y+bk02/mS8rTrdXBiP+0g+gV1K1z/xj7stsHAY2E5Bn1ooa9TndOqck66NC2GMczXcwQ
         iWzeaPQqNa0Dw29o0CSbtNU0EkMY9vVxdmAFzKimknhXAmvWHZhM3BthxJuTy3Her9ii
         dBU2Ymmo9zMf+GI4N1Gl45gyKyFoaiPniCb8cmp3FDaPIyvsHvJnRembJS/ATnOUnHCB
         5TKQ==
X-Forwarded-Encrypted: i=1; AL+hErFm6fuAQ+xoNsfOmXoSaGwMJT50yjwX0PWELp+OkUcC+Ew4Ij87Km5dT3O4e/SvRmql88es/BQ9YPrtJZGP@vger.kernel.org
X-Gm-Message-State: APuU4Z/okCTfN1arAlYJ158lGghwGgz4dMq+sBW9gkpUOMQuTulDIG9I
	gg0IF3q5UmQwsKkEbPvQn+LHDqd8T6SZo5MVXUG3NFvHYcN0Z4iRR5Xh6oS/Zl7UMwbQChp1n/K
	t+PqPjy8LUAsRwPiP9wObIoukV2DJDsobmw4J2O+o5bwetH4yKPZpRiMi4kHnnzqn1JX+
X-Gm-Gg: AZFdTZcgb6nmqV4eSU6nb8of9c6GdycU4cZzu2UVaH2wms+HkVaA4AUe177GyEzuZGc
	ziBfZLa76SeUmxqaoI5awJcEziuTBv7H3/E0SWouIXsGsKeplD7Hj/L5PJ4e89nYYW8oRy0mNIW
	bni1B8N4G8f1ADlpkedcGhTMumrbOjRjFtc41S6+qt4rFFoyScNoiHVRQxzYAWCwbRoFjREBT2r
	1N2BxdwlixogC+3KBVjhJzzW1+7l4yMXCYUgqyuuzn7OTWYhfZuBLeVsZ5oF2+MtfCHMwU/rkfY
	S65PUtUUT5p7ms15LZTzmt1rh4PjJRTGtV+ogqCr3iDt5466yQdPSf0w+/RlJnOFP6hHqSgoeZd
	CDiAQJj/h01gP2C+PtOW+hlsaOaIWrcbpw1t5ke/p2P59BASC+WMugFhkfYWgCx24O/kfUg==
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32740085a.1.1796304580191;
        Thu, 03 Dec 2026 05:29:40 -0800 (PST)
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32732885a.1.1796304579675;
        Thu, 03 Dec 2026 05:29:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:38 -0800 (PST)
Message-ID: <618c165b-4086-4ab6-b5d4-22a6ed080bd9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:36 +0100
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
Subject: Re: [PATCH v27 09/10] arm64: dts: qcom: Add psci reboot-modes for
 monaco boards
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
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PNH1sgjfN9aPGP4covPrMl9hOjp3Vm8e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXzsJZiXrRLlKZ
 2zFIAMvCm2wKqt0iSltsotzcw2vyw2oK87HcyyzMhQfKiv5AscYfr6mlqowVTUwrpvThXyHiwlI
 XNovLjVjrYU/mh+oHcd0gHbZYUF6euslupQU9iw4uEoPxqHho3blqbZ3x1LfRPh8HXIQrRQfg6m
 MSAjJkKVyMdJBOta5m+A1fMjnh096jJ23CK4vX9Mrk7ZS0wqLjbIBubgt+Eh3QWLroKSZOvTPrQ
 ZqiOfXCUQe6zfipJpaf2wIO+0Fjt8//oKvZ2zJNUe51hYoJhbg+OGuGNKlGrGdck9pynebnjoAd
 Llo6fwRooa3fZLjIj26L2gpiNOaVZz7Yy8sV9Tl1wew1w//4qHd4Xn81cFcFtF8tY0TGUHF7uko
 4BoMeH0XVRXneXpUUIs3PR2RNbQ5ATY0CZV3bXaGG61iBR8IoT0YFN6AYE041hk4M1cMWhq/ncs
 6uyHXOYviJ8dlcLDHNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX6c11+ylGRYEd
 SZJhKKkOymtpEiv1fuzAIxlogeyfGrmbn5qQGgHi5BPLQXpDTeDUpmxeZEmPsvNrQGssq72cwza
 f/LhWpbL4dppmFMz90xyPKjernz/l/A=
X-Proofpoint-GUID: PNH1sgjfN9aPGP4covPrMl9hOjp3Vm8e
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b116ec5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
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
> Add PSCI SYSTEM_RESET2 reboot-modes for monaco-evk and
> qcs8300-ride for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
