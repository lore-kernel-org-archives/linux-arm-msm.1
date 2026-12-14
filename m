Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252005;
	b=A5yqM2Q5aYbRZhqPFGRt4fvIJjEk0oHFfsBQ4vKXnWAxufMvVU0CWhINi48CZSK5QcHJ
	 pgu+BGKUPlo3KcHnjUsO2qLk6AAcZzNrbFBgv/Sg2i+O9XC93T2t2RbtzQjWQTGPvuEA+
	 4UnWCo07OdrDG9rWtuDaIeABYNij3ztMK/0g/K5RsE7hkcn9Cn+5FZVIBb1vnI4v7g/cC
	 JSXVlDzwyc9WxwhxFQ9eVDXuOOYKFGLTnonnp4uG8BjV6VHxN1KvU33qCdoveQSQTQKWd
	 lcbzEz+IFAG2BER7gg9+8fIZvH04P925xEWWivM1iLnU1wfEFbwNs92MjLKipGF97vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
	b=4+zOFQ59irhAAjxxnVdwPahvZ5MUrvkQVgYBBIeFTHj7Q2TlN80bOm0dgbf5tOvO+KBF
	 NumsQ+oBY8YuEE0cOYy0xXZObpkAWK/QEN5kpvzOzee945gx7pygBg6gIRZ3W0RPWLDhY
	 WkPN4pjvO5amB9McHMIRuM/SP337iu5EwlZXcvP4CtMhrt5+mPRepsxSv6N+nD8/caL6u
	 n90WmYRb/MyDkrjI1J2IKcdJIVyHzlLqEWzgw9q6iUnuiyyXNgFPel/eATDT6iYGLqpja
	 5hyLTk1ivPjbE8H6tmhTi00+RsxtfEp8XcT4vHPMkQUk5egpN+8GPzlgWBrx7YhBabQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mepxa8I2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSLYRUec;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52C0606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E52C0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mepxa8I2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSLYRUec
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHY4d1966680
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:40:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qjrUfkPgNi04qyg6KMtqdVRO
	ebVC1/aIsnA/wo4kR2Q=; b=Mepxa8I2lhXlABSAM3ezbTiDV2+iP48aR86Ghmxx
	lF2fMOKi3EI5g/lrxdA9Q8zbozDr1yWysGDrTIQRNyaKSCGpQGg5yJe2ui5mfldN
	4T0BvPBIpF8PbyJ5y4jEJSRPqylc1e0zsfqH5biLpNLMlFID1VcBqcDj9AD6OIfx
	L0q+ZBe1ztXkiNAJoMYXUua+KVtWkv4f5i31fxT3N1vpG1dRzP7FzdhA0D5Pdi7s
	oqwrXot5gyiwwECiPke8W6k3SIhrsqsQBr74UUkyH0br7aMr3wdJJko8Zfn90F57
	0qOcP6i5V2WrVtkmT+bEhxB0nNZXOF8cJiwWcGhRQdunIw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8qyx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:40:03 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923d5f78210so68689856d6.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252003; x=1797856803; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
        b=bSLYRUecOuiN9Wul/bDEiRGLQNErFUAJy2yS0W82+8O0xfUg0nnEsozcMwimmItPXd
         5gcsFbc/erh0mzNIA2C8JyqWFoY7Wi0hOdezzi7GOOUBX3d4y6na8Os8lbbg59RH1lbI
         vZEgz+DVXe+NWXgDUWhPAj4Hqq8lBadbA1x3nfip2l4L4658HC7+XFfx84TH+F8HS9XO
         g4SCWFdHdz65decyeNCamBy3euL8wUHHjjAakqMDlV8TIhk9n4VDsid/wTc+igRbMSgT
         BUIHWsW5hVB3I/WlLCtjyb5dAEA/Nsb9ak1+AH7QkCiyTYTpFfcZCRVx97MKasQqDEny
         6FmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252003; x=1797856803;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
        b=RvA96D5Q2S8G0XyGLbe8hBzhmP1LhycCCczU35Gnt881kh81/ljrE2z7hOew/S1AnY
         Bp+2q3M70i2QRmhpzohAmLHYaCykduXcK4+TzfJ1h0ErMMajhoEvga1whiiSdJX6nWk8
         IioiSGjkVnS7Zn/jpfY2/GX8b9OkdbrX0BKr4U7zIWUThjcCJoglJ5536/xlu/Iza/v8
         BzHQHKo/3mbs9iipRCONiiSvthDvSacnFQ/jfikeAq+ywUdoaxIZIpyETxcdXQtkvOnb
         BXu5fLTbETZYWpsQRv6djFQ8jxk3NF+Ey2QCrinqZ7uX8BSC38e8ZXAbr4I6KJo6yaR3
         iYQQ==
X-Forwarded-Encrypted: i=1; AL+hErHps6oGW8dvk3swpbaj+GETRuIUwfOVzUqwH+tUANeHWfCmXnpAf9AhzM+RVH/wa6zZw1cD5YGRBu8+S9qs@vger.kernel.org
X-Gm-Message-State: APuU4Z9k8C0tO22W2yktG92SDJbQwGKVc+t1IYlRqGU3wsqHyslr/Hdc
	MyKtVD6orvsjsIBUffYb4tMowiIfiX6G4Nym0tsmiyL4puRejPbPKhWoy9pggi3x9gsI5wS4BZ+
	LJMIZpeBQ1gsEI6eWtcUw5Hjr+3hwElpeTVGQ688ZAkTFj8cugBqM3EXN/t7Lf/kk8WrT
X-Gm-Gg: AZFdTZdgxGbKeOFbJxFruz3c+f407tpeEeJeS5ZQZULDcAUwawDrDVvAiqggV3r+Tpx
	3rdoiOeAWjYuSWYu7YlCXBOeagZ6VNgKN58XfRTcihD400TrxUNlehVmzNGJDuf4LaMOD16UqMF
	5hpO/qEfDRwZT/nsjPsfjpBrCQUuvZ9JvFsrKvovtqAI2R2IAjTM7+Jb+7QtNVTl5NBIG+EAL53
	0tj4zMvUh6Mro7yKLDk6XT5VZ37pK3eMszwHHFvLiFfz1hv2yN0l9avRAw+IiwCIXoQ2NcgfZHn
	0SaWFtMN/USxnW+CxnIPgQnvY7HlDcqEP0cVPhVx8dsFVi8zyj0tgBCX7/JXuFVSTF4rd9r+Xg5
	2UJQCKaS5pbnwLAjC9kGPPE3RyYQARbXlHYbLsbpWqHnt7db6aB0LcXsCFXWefuuxN8BBhVdM
X-Received: by 2002:ac8:7615:0:b0:560:2320:8ab3 with SMTP id d75a77b69052e-56023209307mr32368781cf.3.1797252003048;
        Mon, 14 Dec 2026 04:40:03 -0800 (PST)
X-Received: by 2002:ac8:7615:0:b0:560:2320:8ab3 with SMTP id d75a77b69052e-56023209307mr32368241cf.3.1797252002249;
        Mon, 14 Dec 2026 04:40:02 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13c8dsm1347884e87.5.2026.12.14.04.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:40:01 -0800 (PST)
Date: Mon, 14 Dec 2026 14:39:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Align battery design
 values with BQ27411 OTP
Message-ID: <czvfnrzl4i3cet2tygepo2yapfbu6bzkktoasdtxjdahthezsn@5rgdvjuu7esa>
References: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXyvIQBZbrskn2
 mAEz+kAGuZWV8zRnWHZGBecQUrWp5TYOfMg8Z0IsFYwbq85LGyP1bIa/yQ9Kty7tMnlqqHGZmaz
 AnVXoc7YX4zdIiZolLe/6twdwJbgpzh016bNZHPTQO9JkWKQ7RfPUTc6xgGS7JHxNCIqCRINoc1
 46iDWJFLQvr8ctOvo7+OZBow+3mZPtxSau189TbjllJWOvwimARjFlVC3PI1DHFm5EH5klLIaae
 aRMMA3U/Z24T3Hytl8q1Pw2ZmW8NMtTFkjrM5Iu4SEMRUZVsD3r1DVBIUfEd2BCWSe9dUqe8wgE
 fpwto1+rhgGAcLWLmZzrBYcqe158BBTrq2Q3cHbsqsc+q4oiSyGhQrD5W2KG9ecXQlPaASEzj9Y
 eUyDaeI3FhyLYLMhv4gJMyun4v9HPFnpJb5Y+mTPSD5W2RKpcOdp+PImXl6FDrH0qtIhl2k+DNP
 dd7AViSGAj0UykPwNvw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fe3a3 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=2bIBg2SvnGtnxbQ5LwAA:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: bopmsvjvAfLIUqzCCAz6T4ykph8IymAy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX8mG4H7VdWvwW
 1BAj4UaIYeYaU53w4OFpY+KmKcbKWbZl6/Q0nzIygyMoBdfAW608ek2N2TBs1FNIlhL2ndG+lSD
 QrvQRzi1c3h5p8D5mFAzI9V72pMKexw=
X-Proofpoint-GUID: bopmsvjvAfLIUqzCCAz6T4ykph8IymAy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 21:33:34, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The TI bq27411 fuel gauge driver expects both
> charge-full-design-microamp-hours and energy-full-design-microwatt-hours
> on the monitored simple-battery node, warning on boot when design energy
> is missing and otherwise reprogramming the RAM-backed data memory
> (Class 82 Block 0) and soft-resetting the gauge whenever DT values
> differ from the chip's factory OTP configuration.
> 
> Dumping BQ27411 Data Memory Class 82 Block 0 (DeviceType 0x0421,
> CHEM_ID 0x3859) over I2C on both devices shows the factory-calibrated
> OTP values:
> - OnePlus 6 (enchilada):  3240 mAh, 12474 mWh (3.85 V), 3200 mV terminate
> - OnePlus 6T (fajita):    3640 mAh, 14014 mWh (3.85 V), 3200 mV terminate
> 
> Add energy-full-design-microwatt-hours and align
> charge-full-design-microamp-hours and voltage-min-design-microvolt with
> the fuel gauge's factory OTP values so bq27xxx_battery_settings()
> validates cleanly without warning or overwriting the gauge RAM.
> 
> Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
