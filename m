Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256790;
	b=nq0tR/jAHqseW5Nv09n49gKf1n9dZK8RiBthGiAeJkxgRrwQdGLKaUG+jpVrYFz/5zDg
	 Zv131wRpRfY91/40IbHydajnzfIZ4S2hSJgz1riyhRjNH0oLttbG/QyO9DL9dYUDo+sX1
	 2gSHF0JnOGEzZMkjsjVEVe56YjzIzq7ubjPhMeppbqUHPD9CywVAitOB5UMbE6mBuISlq
	 NCdcVU8NfAIIyXJCGHWrCzfXN4wBFNdjyHsD4mxi1NfoNIPVnT/S/4dQ3qb4zTjqcDxcQ
	 lnKnXpkwlVclrARUJxwUtuZuxeseJ780hQ0Yc+AwzRbTgDnlUu4evp8JJ+U9a955igA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
	b=zbPifjD63kMj5ja6whIZfKnp+5W8qqXNK85wmojsvxdcCqWm8G2guTNe0trtztHfdFYI
	 8PHCOGXGJdM3v5yQqCHWVG1ZyagwvE33ctP4ojvyEUwUk+BVbWs2IbhqpPc916621UxV0
	 YePfl+XRFbNA9FDIhaDT4OOr2nY+qUXwG0KpWUH+lpwKjghY3EOFHitum/KIkotnoKfuu
	 SelDvJvVUsbX5/LlGhwhDnI0UuMKOYL05EK5VxeXy9KDa5De2xLGavarEeaAUrLVUiwWj
	 T8BezYAz31DD08QUwDMWA1iI50hAnbo6BOO/8g+njJ/7SSYXPJxtEmiAtpsBQxFnUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hT/J7C60";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZy66jBV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AF7606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hT/J7C60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZy66jBV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjuwX2297322
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:59:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=; b=hT/J7C60U4SfH5P9
	AAzmOqrAaCGbIIKY8YGUJhk13qSQzb2zt3MBom1yTxrqz2TmriblEmLgWUBnNDq0
	ZIRKNicK5KImO6VZl3hsD3CtXjgKzVTeEgxtUcOACYhLCcBD8EB2E+hPmoaagzBA
	WI2U4tzDYQfwvYxCpk9W6Jv6o2sod9zqVg9f0hwUcSRi7Q36o/8eeNaXsPLNYPdb
	xR9+9wMUNcrQ19UzO4h88B1Qf2wDwlUgbbP81Y8yqaC3F5xQRsA20wfdJLX5CLVH
	qD4eW5cEgUWqfd1UvALLzbFPzm5udsmrCEhykC4P3vXo49j+EsaLBuODNi4nrT6P
	tg0pXg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu90g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:59:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so2977851cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797256788; x=1797861588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
        b=BZy66jBVL5l2apir16ZrOwaNC3gfZtwRBUImYCFB1lKBbPsZCkyFgGir9DMxvwEIhZ
         ct0AQ1i4LFdI8XWB1kcw3MdwqHc7/xq6WlSl6z4HbvHzQRx5VoltXPHilYqjBfinZpwY
         dSuJwOVKHpiw/2QZlMsTLCJtUPLI4iR7Gxn8yrZlg4tlg7M5rR6MyMUUOH61P5tAWTL4
         d1nxogOqgvGgnCYbykcb2eEu0sQVKUmG15no+4KXjRkoU18a5wt+oFBB+4+0IfQnJT4I
         YMFLQnMiFBv2HmUNB1acJJvdomIE8pCL9B9QpUYPaXQwC6jQcG2vhOD8Hq56pXPCkju/
         B3Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256788; x=1797861588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
        b=DTvQ40PH6VLB9ImZnwq+55iiz0yJaly6bLG5N2tjRr8SggPrpL0v+0mqRfxcqUG2ZT
         pkKe9FZOugRpobMVoVbDTvrh1wyIdg+YJU7qfk+zfnGp8Bim+JA/hffa0b/u8bW/cF1B
         zm+BUXaVBBJxIInKGDIDTWRz1/zlg4aFl2N4QPzf9EqZtVoqDiH0f76wwEBoBTwsygZv
         usfyBISLd2CCMQOshpceUltB8pgx3vJysfK5dKRoM44fAHhhZ/WKNRi4QybD6evq3H+L
         YmIvVaVLEcmFVsHJLtOqXyjAyd18kIkwtak3bHfliLXDqzxoiT6XxmvFxuZMO8CowC/8
         uZfQ==
X-Forwarded-Encrypted: i=1; AL+hErEJIn2aF1Pno2gnO5torwQhMkrdh1MTDyf3ISYFWSD7kfFttNPkY3bQwvCyDY/H1bgOx9M4A4WtiIwDlf+L@vger.kernel.org
X-Gm-Message-State: APuU4Z/y0+K0fv/n6JhpNZOyhG66qT2YfONAZ5Z0V7bySl2QJKE9nkLC
	qUgrTHjIxssLgJ4Q2qvNatPtvRBEA17NK0FD8E7tdkTXtEgW7mp4rSyn4cT1hHnJW489hGHSmkA
	6e6t9bxfMXonsoVYklAToipY5kGQ3ls2tKZPvpa3TI1a8BaOE9EmOOw3DHbo71nQuTGEo
X-Gm-Gg: AZFdTZcX02tW44j4gI+/stBsjk9yR703QS96/vhnSuZ0NIM4SMfykpc4PBUNTtU9Gix
	vLjumMoNJV7X5c0QkcQ6bIi0DxE8/96GxlNEd2vIC4rXDCbTVNFP3+NEOFe8Y6NcZ1qOx1RrqM/
	3ZrPkYDlW8kivYVqLVKR8LKjBLk1hjBZyDt5/09lDHQY+B/NJ8wuQTXeSzn5XYQvgaNkof9tTjM
	P+bUOA9h1YhQAX5y6Q3sjYt1xxqFsTs9jP4uS6vrrNFUMuH6EcnLpWzg8/m9aSR4liWHgZxRynW
	oxOrC8F8/m8qU8s2PavrpJ2+EPqtrbVcYEf7I7RyVwaHrIvTVDCHvuTDGix9T+YjLlDsCOgMSoJ
	WFKITPlpCQMs0O7E/mw5Pb84Oh56zgOjktqcNDDBErnO3MiBiFPSvEtusrv3qU06Wcbwftks=
X-Received: by 2002:a05:622a:4c14:b0:560:25fb:d98a with SMTP id d75a77b69052e-56025fbe2a8mr50469861cf.2.1797256788144;
        Mon, 14 Dec 2026 05:59:48 -0800 (PST)
X-Received: by 2002:a05:622a:4c14:b0:560:25fb:d98a with SMTP id d75a77b69052e-56025fbe2a8mr50469171cf.2.1797256787510;
        Mon, 14 Dec 2026 05:59:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b8631sm179251266b.61.2026.12.14.05.59.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:59:46 -0800 (PST)
Message-ID: <f8b20d50-795d-4068-ba29-af75fd011825@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:59:44 +0100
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
Subject: Re: [PATCH v5] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-mahua-surface-laptop-v5-1-352393efb125@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-mahua-surface-laptop-v5-1-352393efb125@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX3/qg9rTUcncE
 znd9du2Wb0U0XUHf+SYj9k33nI1Frq2Vfkcf4zsS9lGntsx/UxdZOZzIZrAKy83QKkConVO1KyV
 TFnO5jfQpvMDDZwYDuEMVIzwI2cO/SXFY/uy458xvFouDpelc6L9VZvVRRQFz1MOfi4MXAq0EB/
 xZBOSWAq7ZI2hewJ0u91T/7P+nK+FWszN0w/IUlrL2U9fV4BXbudNdXja/6y9JXrsS9fhL5hXcc
 +cvhCJtuXi+rCB7cIzd7t+T0eK+DySltq6GuzPtkCrCxcasHQe7zL3l/mP+ja+EenYA0Gqk2jSS
 dY9SqkFtNyYCZhFdGOhiqByzsGy7WOzb2gPTrqrLvu7p3339A2HC+iytOC7Yw5uj3VDy5B7+kgY
 5lcQHixAENFIQC+oIGhUd5BzIavvZjE3seFxTkJOZugogF92tsv95q7OEbIZLdoSMcCfqIRLuqo
 a8SUgcFJmYtCtLi/k5A==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1ff655 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=TuWqWgRIRCgjWOJVHjEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: ykM9WOEpjefG8EDoS67tBADD0Eo6hBt9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX3pDYbG2luLPD
 KO21Gk4HzJHFQTR18C6tE83dFE2cW10qu3gVTeaUlgto/rIlXGcdtdlmdrAdJD7hY970v7IW2vP
 d57Ucy6yC48L7Cn/o+ptCX10Pf2OdP8=
X-Proofpoint-GUID: ykM9WOEpjefG8EDoS67tBADD0Eo6hBt9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140055

On 12/7/26 10:18 AM, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.

[...]

> +&remoteproc_adsp {
> +	firmware-name = "qcom/glymur/microsoft/mahua/qcadsp8480.mbn",
> +			"qcom/glymur/microsoft/mahua/adsp_dtbs.elf";

Sashiko has concerns about "microsoft/mahua" and so do I..

"glymur/microsoft/sl8_13p8/qcadsp..."

(or just sl8 if the fw is the same?)

[...]

> +	ts_default: ts-default-state {
> +		int-n-pins {
> +			pins = "gpio43";
> +			function = "gpio";
> +			bias-disable;
> +		};
> +
> +		reset-n-pins {
> +			pins = "gpio48";
> +			function = "gpio";
> +			drive-strength = <2>;
> +			bias-disable;
> +			output-high;

The output-high is unnecessary, the driver asserts it already

otherwise:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
