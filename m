Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647815;
	b=c936sdaA1ArdaSBox4OZZnwadsxs08v5E8uLTr7Mf4WjAWZW50gKpTGSrgN3hQeb2xVT
	 Jxd9s/vaetcADbZjFwPjNKdp20RE5g08YfmZStpHN4/R/fIufaXpKWH5N0Tz3OONMIGI2
	 g+Jsay4wnEqzmPSRdptMH0jwsxc29pbpZ4EBNteGqkV3Wt7Flkcaz+uGf6d4o8+ZJwVJK
	 MEW4UtPXXLmcvCmJAcPgJiBPQmtIUo9Y6uKo4K8fWYrAQRj3DdfCRC+X+5JtNVi+zo6Fn
	 oxomIgAE0BT0D8ikP6eFyTzXVKR7QV/ToOMflCvfzxLxrPsXT/m4N6Lu5xDDfDTHl4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=;
	b=lOGsDn1sFQf/Tw012iEJtZsa3ZzvJNCZwuNr2+w3u7zAa9TYAoNPQs8Gi6FmXyHEep5X
	 gM7rSMKHI4Ze421xqJUY/LRLi10mQuT2wlAyL7L+w7taafOGrNnpxSNwRqKdsjybnIH6i
	 qSEP+Mmv/ZdOAcu51ho2uz26EmgdecTj9vD2FBL5x6G2FEmtfZWVtOIdD5hfp4e4xKQG6
	 49oBAIfBNh4rAy62M3NIRl7RA7BdqVKFUe1vBx4JuIDyhz2W/P6wHhKhrusesoIA11jtt
	 WB1LGPtC4Qet/geqGkp+x7/rCVSyzcgyHlgl6t1b/0NSrNxzaoCNkWmK/oGuViG5U4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M02FCqrD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZs7778F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFD7606A334
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFD7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M02FCqrD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZs7778F
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ0I42875739
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:50:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=; b=M02FCqrDr2n18+z1
	0mqe4ZkcuovSqMlz9gPxNPoZ0X1sunCCwy6P0opBZEJzx2PCdfHYesC3JiLjz/DT
	PJSCsYKjqkyByBl6o/5R1TbkR8PofPKjt9PCN1kz6LSO19GfMkGbA0O6EnUemJGU
	NCRQPRss5ELuxETEqYE9iCDDW2io8nTTpOOHOkt6nrHgcRH+U1yldquLYsiNDXdc
	ay8Xw3iLjsr8xwU4IUO2UtTCO79wdTwh2Y54C8cawjIbEAvW30SdLxTB98RKGMfZ
	pvraNZ1thcHMMAnf5fJUEOSHI63zzbh+bHdHnZ1wM6Fn5N63Qy5qwqBVoKgPZ7cR
	U3fVjg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8rms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:50:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so6186171cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647813; x=1797252613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=;
        b=WZs7778FtiL88XZ73fSkzBbzXm6c93Ol3hMt3zsf7Fw3g0s078/MLG5brXARsaiyFF
         tC3MnthUFbVQmtcWpC2LFQWquiyU7RC2y1s7XFh5UVr3aa+I/fHuG5TW4KzJVgp/4blV
         n3BiPfXl7I+NQ6R5P5GsARQ0HYsCSWOczgdlcUH999oyC67YJW/pg7vrctTWPA3g/cQz
         ywNNX8UdJqpdVmR5BxvdAdrSQd84M6CHhoAS3xgpE6XV0NCtsnVro6MjwCn5AUF7WjbD
         XqFHvV9dPt/5QrBaatORHQuT4UTs4JVCWsnkqSu6FVYNNCQYhXbAolAax6fJpaiJOoFZ
         cRuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647813; x=1797252613;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=;
        b=PZprIL7VJF2ZPL4rzBfMuPBIuM+aje6ZoWviKpsHnPYLegCKim4B8i+M9MnzhqGhkJ
         P/Ta/6Ev0aBdBa6CzZkqyb7IW7CS18TMkL6mre8tY7INv/jsUCJyMSFKi9JzmWFMfQC2
         EoVq+vi3kanru/o/SBYPcwb6pX/0/0fNlp3ue1Czh3oxV2R8yqwARMkoPARGSCjAaJ1f
         S1xwHGSPCGkj2sDWzIlptajaSXzPGWWYxMc40UqyUKHCvoEUdbq+vl1/uy98rhM7Iaqz
         YeMOzFl4zTc+tlE3RSrgVDaJraMUYrR6I5cHTYhSN6sbZp34BV1JgwPK+WUa/fnpGPud
         ZsFw==
X-Forwarded-Encrypted: i=1; AL+hErH6A7Il/H/h1ua0f/3dkG/WKw9b/cNfFojDr+aSG+GHSkmMe9FE6XkfOI69KM2xKdVMBolnfNBU7qBwXMm4@vger.kernel.org
X-Gm-Message-State: APuU4Z8IiXqT4oWJD9hVhEhfP5QL9Vl4GyJpk/fyCyh9pydFQ1jSlwC4
	5gbJEEcs+5i1EnzuUo01Ia/c4HrxH85VBqVCpOI2j01/tugIb8x2+/dXrHCdHOyhF4brATemRMv
	IUJomPdKNJY7sEX08apjRevRU04auF1dDgHJgFB6ZkSXA1AcATlsoG1flz+sljZD6eq96
X-Gm-Gg: AZFdTZfwG/J7Xb84pVK4EFj1QKD6JKJ2Fq/03QUsRgoxmZ9J5h2uWSXOnxGyeKo62bw
	i/VP715QANemnoqPEDlxVp6LFvnVvy5+QdAwsCw9DuE46DoqWaiReCUAErJaf6Cb4ZcIjfBVj9a
	gVj91/td3IV0r6oTGyZFxZzsV8xTYVZkLAv1S6kAJrTfvucG5IChMF2D7BQlFN3yqqortlesi2x
	h6f7jBrvDSvgdaDIZBVX3JhUYISwfuTNlgij3eNu1GAwm8HOshTXhfmkOQjtyi4zyqpoHYYjHHF
	LEAYB0oofQ8WJy+86IwBJ1mZIDmE+dvVKa+exnZzVF3XhkRQ5+3X8YgJFOWfxdcaSh/wW9co0Qr
	yUr3t8QnuaI3kRSexL6bppVAC7+OBXAYotmqB7SnbudxBLjVpox7ITo6Q6BBhy3OHxQHA7A==
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1258645785a.0.1796647812674;
        Mon, 07 Dec 2026 04:50:12 -0800 (PST)
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1258639885a.0.1796647812187;
        Mon, 07 Dec 2026 04:50:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2d1asm3052127a12.9.2026.12.07.04.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:50:11 -0800 (PST)
Message-ID: <0b9ad0a7-7866-4add-8331-0510ea8f6f7f@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:50:06 +0100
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
Subject: Re: [PATCH v28 07/10] arm64: dts: qcom: Add psci reboot-modes for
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-7-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-7-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXzU/Yu/qM7z8Z
 QbRaZ2E3mOc+X6MY2Su1vOc8oYj3EIOld3Ht3DiWhfcf4N68h1iIr0/8uGwphW7twXVqueItvrg
 a6aDAP86xvtUC1z7+UNsnN+CZlsCDp0=
X-Proofpoint-ORIG-GUID: D8NeOXsH-lgdHa3f9_oUEpTv939iowPc
X-Proofpoint-GUID: D8NeOXsH-lgdHa3f9_oUEpTv939iowPc
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab85 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX9AKHP4Vp8a4r
 6Q0QY0qWvtHXWRyEA5fcCDxpqse82VoZKrXTGa1zkQEVFEQ9B9nPAgKzWRObwIrkPc1uTdI1YMQ
 WPNbJBRjjQ/JU0iM61KpYcGJIYE0ATzMOX8cstrxt7Y8jdx+qVLidsUbEdkteR/pF+O7UWWi5vs
 hZ9HeE3DexiTG2tSCd/zkK5UE8KeUzgJFl73J/Qlte0Y246L7pv3TO4/Crm6O1vfXdN03jjd+OO
 M2RWmKVbLt1v30K5rVbnP0yrpzbjQwGY2A2WFE2PrNR63JrzupnCME//wm1vRqetGI+dCRkO/3y
 jFoyDLzdHzzDVbOGbMwYpnNVOh/E5IKSKFYiixfRnoizrwHc3bG25F8Dz+uE/IfoUPiShaflWI3
 b1iSjW2ELdAD1vAL0d1VLzR7ZM93WcaTa3Pa+AqUd3tNiQf09+pHDwtpQvQ9Z4GlYlHt0aNumjM
 +lTRWQKdRMGAui9qWFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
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
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
